import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:image/image.dart' as img;
import 'package:masiro/misc/desktop_notification_service.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/tts/reader_tts_service.dart';
import 'package:masiro/tts/tts_bookmark.dart';
import 'package:masiro/tts/tts_log.dart';
import 'package:masiro/tts/tts_settings_store.dart';
import 'package:path/path.dart' as p;

/// 把 TTS 状态同步给 Android 桌面卡片，并接收卡片按钮发回的命令。
class TtsWidgetService {
  TtsWidgetService._();

  static final TtsWidgetService instance = TtsWidgetService._();
  static const MethodChannel _updateChannel =
      MethodChannel('com.qingnovel.masiro/tts_widget');
  static const MethodChannel _actionChannel =
      MethodChannel('com.qingnovel.masiro/tts_actions');
  static const MethodChannel _readingWidgetChannel =
      MethodChannel('com.qingnovel.masiro/widgets');
  static const MethodChannel _backgroundChannel =
      MethodChannel('com.qingnovel.masiro/tts_background');

  Timer? _timer;
  Timer? _coverRetryTimer;
  int _coverRetryCount = 0;
  bool _started = false;
  bool _updating = false;
  bool _dirty = false;
  String? _lastSignature;
  DateTime? _lastStartAt;
  bool _startInFlight = false;
  Future<void> _commandChain = Future<void>.value();
  final Map<String, String> _coverCache = <String, String>{};
  String _sessionOrigin = 'app';

  bool get _suppressSystemOverlay => _sessionOrigin == 'tts_card';

  void start() {
    if (_started || (!Platform.isAndroid && !isOhos && !Platform.isWindows)) {
      return;
    }
    _started = true;
    TtsLog.i('tts widget service start platform=${Platform.operatingSystem}');
    DesktopNotificationService.instance.onTtsCommand = handleCommand;
    ReaderTtsService.instance.addListener(_schedule);
    if (Platform.isAndroid || isOhos) {
      _actionChannel.setMethodCallHandler((call) async {
        if (call.method == 'command') {
          final arguments = call.arguments;
          if (arguments is Map) {
            await handleCommand(
              '${arguments['command'] ?? ''}',
              origin: '${arguments['origin'] ?? 'app'}',
            );
          } else {
            await handleCommand('${arguments ?? ''}');
          }
        }
        return null;
      });
      _backgroundChannel.setMethodCallHandler((call) async {
        if (call.method == 'checkReady') {
          _notifyBackgroundReady();
        }
        return null;
      });
    }
    _notifyBackgroundReady();
    Timer(const Duration(seconds: 1), _notifyBackgroundReady);
    _schedule();
  }

  void _notifyBackgroundReady() {
    if (Platform.isWindows) return;
    TtsLog.i('tts background ready request');
    unawaited(
      _backgroundChannel.invokeMethod<void>('ready').catchError((Object _) {}),
    );
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 350), () => unawaited(_run()));
  }

  /// 设置页修改卡片样式后立即刷新桌面卡片。
  void refresh() {
    _lastSignature = null;
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 700), () => unawaited(_run()));
  }

  Future<void> _run() async {
    if (_updating) {
      _dirty = true;
      return;
    }
    _updating = true;
    do {
      _dirty = false;
      try {
        await _push();
      } catch (error) {
        TtsLog.i('tts-widget update failed: $error');
      }
    } while (_dirty);
    _updating = false;
  }

  Future<void> _push() async {
    final service = ReaderTtsService.instance;
    final active = service.isActive;
    TtsLog.i(
      'tts-origin=${_sessionOrigin} active=$active '
      'suppressOverlay=$_suppressSystemOverlay',
    );
    if (!active && !_startInFlight) _sessionOrigin = 'app';
    // 加载下一段时播放器会短暂处于 loading；不要每句都刷卡片。
    if (active && !service.isPlaying && !service.isPaused) {
      return;
    }
    final bookmark = await TtsBookmarkStore.instance.load();
    final ttsSettings = await const TtsSettingsStore().load();
    final cardStyle = ttsSettings.ttsWidgetStyle.isNotEmpty
        ? ttsSettings.ttsWidgetStyle
        : (isOhos ? 'mask' : 'gradient');
    final title = (active ? service.activeBookTitle : null) ??
        bookmark?.novelTitle ??
        '';
    final chapter = (active ? service.activeChapterTitle : null) ??
        bookmark?.chapterTitle ??
        '';
    final coverUrl = (active ? service.activeCoverUrl : null)?.trim().isNotEmpty == true
        ? service.activeCoverUrl!.trim()
        : (bookmark?.coverUrl ?? '');
    final novelId = active ? service.activeNovelId : bookmark?.novelId;
    final chapterId = active ? service.activeChapterId : bookmark?.chapterId;
    final signature = jsonEncode(<String, Object?>{
      'active': active,
      'playing': service.isPlaying,
      'paused': service.isPaused,
      'rate': service.rate,
      'title': title,
      'chapter': chapter,
      'style': cardStyle,
      'coverUrl': coverUrl,
      'continueBackground': ttsSettings.playAfterLeavingReader,
      'systemOverlay':
          ttsSettings.systemOverlayEnabled && !_suppressSystemOverlay,
      'novelId': novelId,
      'chapterId': chapterId,
    });
    if (signature == _lastSignature) return;
    final route = novelId != null && chapterId != null
        ? 'masiro://reader?novel_id=$novelId&chapter_id=$chapterId'
        : 'masiro://tts/resume';
    if (Platform.isWindows) {
      if (active) {
        await DesktopNotificationService.instance.showTts(
          title: title,
          chapter: chapter,
          rate: service.rate,
          playing: service.isPlaying,
        );
      } else {
        await DesktopNotificationService.instance.hideTts();
      }
      _lastSignature = signature;
      return;
    }
    if (isOhos) {
      final pushed = await _pushOhos(
        active: active,
        title: title,
        chapter: chapter,
        coverUrl: coverUrl,
        novelId: novelId,
        chapterId: chapterId,
        rate: service.rate,
        playing: service.isPlaying,
        style: cardStyle,
      );
      if (!pushed) {
        _lastSignature = null;
        if (_coverRetryCount < 3) {
          _coverRetryCount++;
          _coverRetryTimer?.cancel();
          _coverRetryTimer = Timer(const Duration(milliseconds: 1500), () {
            unawaited(_run());
          });
        }
        return;
      }
      _coverRetryCount = 0;
      _lastSignature = signature;
      return;
    }
    String coverPath = '';
    if (coverUrl.isNotEmpty) {
      try {
        coverPath = (await DefaultCacheManager().getSingleFile(coverUrl)).path;
      } catch (_) {
        coverPath = '';
      }
    }
    await _updateChannel.invokeMethod<void>('update', jsonEncode(<String, Object?>{
      'active': active,
      'playing': service.isPlaying,
      'paused': service.isPaused,
      'rate': service.rate,
      'title': title,
      'chapter': chapter,
      'style': cardStyle,
      'coverPath': coverPath,
      'hasBookmark': bookmark != null,
      'continueBackground': ttsSettings.playAfterLeavingReader,
      'systemOverlay':
          ttsSettings.systemOverlayEnabled && !_suppressSystemOverlay,
      'route': route,
    }));
    _lastSignature = signature;
    if (Platform.isAndroid) {
      unawaited(
        _backgroundChannel
            .invokeMethod<void>('active', active)
            .catchError((Object _) {}),
      );
    }
  }

  /// 供 TTS 播放前预取封面，保证后台播控/AvSession 路径也有持久封面。
  Future<String> ensureOhosCover({
    required String coverUrl,
    required int? novelId,
  }) {
    return _ohosCover(coverUrl, novelId);
  }

  Future<String> _ohosCover(String coverUrl, int? novelId, {bool allowNetwork = true}) async {
    if (coverUrl.isEmpty || novelId == null) return '';
    final key = '$novelId|$coverUrl';
    final cachedPath = _coverCache[key];
    if (cachedPath != null && File(cachedPath).existsSync()) return cachedPath;
    try {
      String? dir;
      try {
        dir = await _readingWidgetChannel.invokeMethod<String>(
          'ttsCoverDirectory',
        );
      } catch (_) {
        dir = null;
      }
      dir ??= await _readingWidgetChannel.invokeMethod<String>(
        'coverDirectory',
      );
      if (dir == null || dir.isEmpty) return '';
      final target = File(p.join(dir, 'tts-$novelId.png'));
      if (target.existsSync()) {
        _coverCache[key] = target.path;
        return target.path;
      }
      if (!allowNetwork) return '';
      final cached = await DefaultCacheManager().getSingleFile(coverUrl);
      final bytes = await cached.readAsBytes();
      // 封面转码不能在主 isolate 做，否则播放/返回首页时会掉帧。
      final png = await compute(_ttsWidgetPng, bytes);
      if (png == null) return '';
      await target.parent.create(recursive: true);
      await target.writeAsBytes(png, flush: true);
      _coverCache[key] = target.path;
      return target.path;
    } catch (_) {
      return '';
    }
  }

  Future<bool> _pushOhos({
    required bool active,
    required String title,
    required String chapter,
    required String coverUrl,
    required int? novelId,
    required int? chapterId,
    required double rate,
    required bool playing,
    required String style,
  }) async {
    final coverPath = await _ohosCover(coverUrl, novelId);
    if (coverUrl.isNotEmpty && coverPath.isEmpty) {
      TtsLog.i('tts-widget wait for cover novel=$novelId');
      return false;
    }
    final items = <Map<String, Object?>>[];
    if (novelId != null && chapterId != null) {
      items.add(<String, Object?>{
        'id': '$novelId',
        'type': chapterId,
        'title': title,
        'progress': '${rate.toStringAsFixed(1)}×',
        'coverPath': coverPath,
        'sourceName': chapter,
        'uri': 'masiro://tts/resume',
      });
    }
    // 全尺寸与最小听书卡片各两种样式。
    for (final kind in const [
      'tts',
      'ttsGradient',
      'ttsMini',
      'ttsMiniGradient',
    ]) {
      final style = switch (kind) {
        'tts' => 'mask',
        'ttsGradient' => 'gradient',
        'ttsMini' => 'mini',
        _ => 'miniGradient',
      };
      await _readingWidgetChannel.invokeMethod<void>('update', jsonEncode({
        'kind': kind,
        'title': title,
        'subtitle': chapter,
        'playing': playing,
        'active': active,
        'style': style,
        'locked': false,
        'items': items,
      }));
    }
    return true;
  }

  Future<void> handleCommand(String command, {String origin = 'app'}) {
    // 卡片按钮可能在同一秒内连续到达；串行处理，避免并发 startChapter。
    final next = _commandChain.then((_) => _handleCommand(command, origin));
    _commandChain = next.catchError((Object _) {});
    return next;
  }

  Future<void> _handleCommand(String command, String origin) async {
    final service = ReaderTtsService.instance;
    TtsLog.i('tts command=$command origin=$origin active=${service.isActive} inFlight=$_startInFlight');
    if (_startInFlight) return;
    if (command.startsWith('playNovel:')) {
      final novelId = int.tryParse(command.substring('playNovel:'.length));
      if (novelId == null || novelId <= 0) return;
      _sessionOrigin = origin;
      _startInFlight = true;
      try {
        await service.resumeNovel(novelId);
      } finally {
        _startInFlight = false;
        _lastStartAt = DateTime.now();
      }
      _schedule();
      return;
    }
    final now = DateTime.now();
    final withinStartWindow = _lastStartAt != null &&
        now.difference(_lastStartAt!) < const Duration(milliseconds: 1200);
    switch (command) {
      case 'pause':
        await service.pause();
      case 'stop':
        await service.stop();
        _sessionOrigin = 'app';
      case 'toggle':
        if (!service.isActive) {
          _sessionOrigin = origin;
          if (withinStartWindow) return;
          _lastStartAt = now;
          _startInFlight = true;
          try {
            await service.resumeFromBookmark();
          } finally {
            _startInFlight = false;
            _lastStartAt = DateTime.now();
          }
        } else if (withinStartWindow) {
          // 双击播放键时，第二次 toggle 不能把刚开始的播放暂停。
          return;
        } else if (service.isPaused) {
          _sessionOrigin = origin;
          await service.resume();
        } else {
          await service.pause();
        }
      case 'resume':
      case 'play':
        if (service.isActive) {
          if (withinStartWindow) return;
          if (service.isPaused) {
            _sessionOrigin = origin;
            await service.resume();
          }
        } else {
          _sessionOrigin = origin;
          if (withinStartWindow) return;
          _lastStartAt = now;
          _startInFlight = true;
          try {
            await service.resumeFromBookmark();
          } finally {
            _startInFlight = false;
            _lastStartAt = DateTime.now();
          }
        }
      case 'speedUp':
        await service.setRate(
          (service.rate + 0.1).clamp(0.5, 3.0).toDouble(),
        );
      case 'speedDown':
        await service.setRate(
          (service.rate - 0.1).clamp(0.5, 3.0).toDouble(),
        );
    }
    _schedule();
  }
}


Uint8List? _ttsWidgetPng(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  return decoded == null ? null : img.encodePng(decoded);
}
