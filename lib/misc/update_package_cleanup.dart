import 'dart:io';

import 'package:masiro/misc/app_version.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 记住已打开的更新安装包；应用版本真正变化后，在下次启动时删除旧包。
///
/// 用户取消更新时版本不变，安装包会保留，便于重试。
class UpdatePackageCleanup {
  UpdatePackageCleanup._();

  static const _pathKey = 'pending_update_package_path';
  static const _versionKey = 'pending_update_package_version';

  static Future<void> markOpened(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pathKey, path);
    await prefs.setString(_versionKey, appVersion);
  }

  static Future<void> cleanupIfUpdated() async {
    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString(_pathKey);
    final version = prefs.getString(_versionKey);
    if (path == null || path.isEmpty || version == appVersion) {
      return;
    }
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // 文件仍被安装器占用时保留，下次启动继续处理。
      return;
    }
    await prefs.remove(_pathKey);
    await prefs.remove(_versionKey);
  }
}
