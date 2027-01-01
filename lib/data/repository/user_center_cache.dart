import 'dart:convert';

import 'package:masiro/data/repository/model/user_center.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 个人主页头部缓存。先显示上次数据，再由页面在后台核对更新。
class UserCenterCache {
  UserCenterCache._();

  static const _prefix = 'user_center_profile_cache_';

  static Future<UserCenterProfile?> load(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_prefix$key');
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return UserCenterProfile.fromCacheJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(String key, UserCenterProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_prefix$key', jsonEncode(profile.toJson()));
  }
}
