import 'dart:async';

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
  bool _visible = false;
  bool hostVisible = false;
  void Function()? onHostVisibilityChanged;
  String? _themeKey;
  void Function(int index)? onTabSelected;
  void Function(int index)? onTabReselect;

  Future<void> init() async {
    if (!isOhos) return;
    try {
      supported = await _channel
              .invokeMethod<bool>('isSupported')
              .timeout(const Duration(seconds: 2)) ??
          false;
      final prefs = await SharedPreferences.getInstance();
      enabled = supported && (prefs.getBool(preferenceKey) ?? true);
    } catch (_) {
      supported = false;
      enabled = false;
    }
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
    try {
      await _channel.invokeMethod<void>('setEnabled', {
        'enabled': enabled,
      });
    } catch (_) {}
  }

  void setHostVisible(bool value) {
    if (hostVisible == value) return;
    hostVisible = value;
    onHostVisibilityChanged?.call();
  }

  Future<void> setVisible(bool value) async {
    if (!isOhos || _visible == value) return;
    _visible = value;
    try {
      await _channel.invokeMethod<void>('setVisible', {'visible': value});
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
    enabled = value;
  }
}
