import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:masiro/misc/platform.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 鸿蒙 API 23+ 原生 HDS 悬浮底部页签的开关与路由同步。
class HdsNavService {
  HdsNavService._();

  static final HdsNavService instance = HdsNavService._();
  static const MethodChannel _channel =
      MethodChannel('com.qingnovel.masiro/hds_nav');
  static const String preferenceKey = 'harmony_hds_nav_enabled';

  bool supported = false;
  bool enabled = false;
  bool configuredEnabled = true;
  double systemBottomInset = 0;
  bool _visible = false;
  bool hostVisible = false;
  int _routeDepth = 0;
  double bottomOverlayInset = 0;
  final ValueNotifier<int> statusVersion = ValueNotifier<int>(0);
  final ValueNotifier<double> bottomOverlayInsetNotifier =
      ValueNotifier<double>(0);
  String? _themeKey;
  Future<void>? _initFuture;
  void Function(int index)? onTabSelected;
  void Function(int index)? onTabReselect;

  Future<void> init() {
    return _initFuture ??= _init();
  }

  Future<void> _init() async {
    if (!isOhos) return;
    _channel.setMethodCallHandler((call) async {
      final index = call.arguments is int
          ? call.arguments as int
          : int.tryParse('${call.arguments ?? ''}') ?? -1;
      if (index < 0) return null;
      if (call.method == 'onTabSelected') {
        onTabSelected?.call(index);
      } else if (call.method == 'onTabReselect') {
        onTabReselect?.call(index);
      }
      return null;
    });
    var probe = false;
    for (var attempt = 0; attempt < 6; attempt++) {
      try {
        final value = await _channel
            .invokeMethod<bool>('isSupported')
            .timeout(const Duration(seconds: 1));
        if (value != null) {
          probe = value;
          break;
        }
      } catch (_) {}
      await Future<void>.delayed(Duration(milliseconds: 300 + attempt * 250));
    }
    supported = probe;
    final prefs = await SharedPreferences.getInstance();
    configuredEnabled = prefs.getBool(preferenceKey) ?? true;
    enabled = supported && configuredEnabled;
    statusVersion.value++;
    _updateBottomOverlayInset();
    try {
      await _channel.invokeMethod<void>('setEnabled', {
        'enabled': enabled,
      });
    } catch (_) {}
    await _applyVisibility();
  }

  void _updateBottomOverlayInset() {
    final value = (isOhos && supported && enabled)
        ? systemBottomInset + 64
        : 0.0;
    if (bottomOverlayInset == value) return;
    bottomOverlayInset = value;
    bottomOverlayInsetNotifier.value = value;
  }

  void setSystemBottomInset(double value) {
    if (systemBottomInset == value) return;
    systemBottomInset = value;
    _updateBottomOverlayInset();
  }

  void setHostVisible(bool value) {
    if (hostVisible == value) return;
    hostVisible = value;
    unawaited(_applyVisibility());
  }

  void setRouteDepth(int depth) {
    final value = depth < 0 ? 0 : depth;
    if (_routeDepth == value) return;
    _routeDepth = value;
    unawaited(_applyVisibility());
  }

  Future<void> _applyVisibility() async {
    if (!isOhos) return;
    final visible = supported && enabled && hostVisible && _routeDepth == 0;
    if (_visible == visible) return;
    _visible = visible;
    // 弹窗高度跟随本次运行是否启用 HDS，不跟随当前路由是否显示 HDS。
    _updateBottomOverlayInset();
    try {
      await _channel.invokeMethod<void>('setVisible', {'visible': visible});
    } catch (_) {}
  }

  Future<void> setTheme({
    required Color primary,
    required Color unselected,
    required Color surface,
  }) async {
    if (!isOhos || !supported) return;
    String hex(Color color) {
      // Flutter 3.27 does not have Color.toARGB32().
      // ignore: deprecated_member_use
      final argb = color.value;
      return '#${argb.toRadixString(16).padLeft(8, '0')}';
    }
    final payload = <String, String>{
      'primary': hex(primary),
      'unselected': hex(unselected),
      'surface': hex(surface),
    };
    final key = '${payload['primary']}|${payload['unselected']}|'
        '${payload['surface']}';
    if (_themeKey == key) return;
    _themeKey = key;
    try {
      await _channel.invokeMethod<void>('setTheme', payload);
    } catch (_) {}
  }

  Future<void> setSelected(int index) async {
    if (!isOhos) return;
    try {
      await _channel.invokeMethod<void>('setSelected', {'index': index});
    } catch (_) {}
  }

  Future<void> setEnabled(bool value) async {
    if (!isOhos || !supported) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(preferenceKey, value);
    // 只改配置值，不改本次运行实际底栏；重启后才切换 HDS/默认底栏。
    configuredEnabled = value;
  }
}
