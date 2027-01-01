import 'package:flutter/services.dart';
import 'package:masiro/misc/platform.dart';

/// 查询鸿蒙当前窗口形态。只用于识别自由悬浮小窗。
class OhosWindow {
  const OhosWindow._();

  static const MethodChannel _channel =
      MethodChannel('com.qingnovel.masiro/window');

  static Future<bool> isFloating() async {
    if (!isOhos) return false;
    try {
      final status = await _channel.invokeMethod<int>('getWindowStatus');
      return status == 4;
    } catch (_) {
      return false;
    }
  }
}
