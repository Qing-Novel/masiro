import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/toast.dart';
import 'package:masiro/tts/reader_tts_service.dart';
import 'package:masiro/tts/tts_settings_store.dart';
import 'package:masiro/tts/tts_widget_service.dart';

/// 系统桌面听书悬浮条总开关。默认关闭，与“退出阅读页继续播放”分离。
class TtsOverlayCard extends StatefulWidget {
  const TtsOverlayCard({super.key});

  @override
  State<TtsOverlayCard> createState() => _TtsOverlayCardState();
}

class _TtsOverlayCardState extends State<TtsOverlayCard>
    with WidgetsBindingObserver {
  static const _channel = MethodChannel('com.qingnovel.masiro/tts_overlay');
  static const _store = TtsSettingsStore();

  bool _enabled = false;
  bool _loading = true;
  bool _pendingPermission = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _load() async {
    final settings = await _store.load();
    if (!mounted) return;
    setState(() {
      _enabled = settings.systemOverlayEnabled;
      _loading = false;
    });
  }

  Future<bool> _hasPermission() async {
    try {
      return await _channel.invokeMethod<bool>('hasPermission') ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> _syncNative() async {
    if (isAndroid) {
      TtsWidgetService.instance.refresh();
    } else if (isOhos) {
      await ReaderTtsService.instance.refreshOhosOverlay();
    }
  }

  Future<void> _save(bool value) async {
    final settings = await _store.load();
    await _store.save(settings.copyWith(systemOverlayEnabled: value));
  }

  Future<void> _toggle(bool value) async {
    if (_loading) return;
    if (!value) {
      setState(() {
        _enabled = false;
        _pendingPermission = false;
      });
      await _save(false);
      await _syncNative();
      return;
    }
    final granted = await _hasPermission();
    if (granted) {
      setState(() => _enabled = true);
      await _save(true);
      await _syncNative();
      return;
    }
    _pendingPermission = true;
    try {
      final requested = await _channel.invokeMethod<bool>('requestPermission');
      if (!isAndroid && (requested ?? false)) {
        _pendingPermission = false;
        final nowGranted = await _hasPermission();
        if (!mounted) return;
        if (nowGranted) {
          setState(() => _enabled = true);
          await _save(true);
          await _syncNative();
        } else {
          context.localizations().operationFailed.toast();
        }
      }
    } catch (_) {
      _pendingPermission = false;
      if (mounted) context.localizations().operationFailed.toast();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_pendingPermission) return;
    _pendingPermission = false;
    unawaited(_completePermissionRequest());
  }

  Future<void> _completePermissionRequest() async {
    final granted = await _hasPermission();
    if (!mounted) return;
    if (!granted) {
      context.localizations().operationFailed.toast();
      return;
    }
    setState(() => _enabled = true);
    await _save(true);
    await _syncNative();
  }

  @override
  Widget build(BuildContext context) {
    final zh = Localizations.localeOf(context).languageCode.startsWith('zh');
    return Card(
      clipBehavior: Clip.hardEdge,
      child: SwitchListTile(
        value: _enabled,
        secondary: const Icon(Icons.picture_in_picture_alt_rounded),
        title: Text(zh ? '系统悬浮控制条' : 'System TTS overlay'),
        subtitle: Text(
          zh
              ? '在系统桌面显示听书控制条；默认关闭。开启时需要授予悬浮窗权限。'
              : 'Show TTS controls over the system desktop. Off by default; requires overlay permission.',
        ),
        onChanged: _loading ? null : _toggle,
      ),
    );
  }
}
