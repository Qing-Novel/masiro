import 'dart:convert';

import 'package:masiro/data/repository/model/user_center.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 个人主页头部缓存。先显示上次数据，再由页面在后台核对更新。
class UserCenterTabsSnapshot {
  final List<UserCenterPost> posts;
  final bool postsLoaded;
  final int postsPage;
  final bool postsNoMore;
  final List<UserCenterUser> follows;
  final bool followsLoaded;
  final List<UserCenterUser> fans;
  final bool fansLoaded;
  final UserCenterBooks? books;
  final bool booksLoaded;
  final int selectedTab;

  const UserCenterTabsSnapshot({
    this.posts = const [],
    this.postsLoaded = false,
    this.postsPage = 0,
    this.postsNoMore = false,
    this.follows = const [],
    this.followsLoaded = false,
    this.fans = const [],
    this.fansLoaded = false,
    this.books,
    this.booksLoaded = false,
    this.selectedTab = 0,
  });

  Map<String, Object?> toJson() => <String, Object?>{
        'posts': posts.map((post) => post.toJson()).toList(),
        'postsLoaded': postsLoaded,
        'postsPage': postsPage,
        'postsNoMore': postsNoMore,
        'follows': follows.map((user) => user.toJson()).toList(),
        'followsLoaded': followsLoaded,
        'fans': fans.map((user) => user.toJson()).toList(),
        'fansLoaded': fansLoaded,
        'books': books?.toJson(),
        'booksLoaded': booksLoaded,
        'selectedTab': selectedTab,
      };

  factory UserCenterTabsSnapshot.fromJson(Map<String, dynamic> json) {
    List<T> listOf<T>(String key, T Function(Map<String, dynamic>) parse) {
      return ((json[key] as List?) ?? const [])
          .whereType<Map>()
          .map((item) => parse(Map<String, dynamic>.from(item)))
          .toList();
    }

    return UserCenterTabsSnapshot(
      posts: listOf('posts', UserCenterPost.fromJson),
      postsLoaded: json['postsLoaded'] == true,
      postsPage: (json['postsPage'] as num?)?.toInt() ?? 0,
      postsNoMore: json['postsNoMore'] == true,
      follows: listOf('follows', UserCenterUser.fromJson),
      followsLoaded: json['followsLoaded'] == true,
      fans: listOf('fans', UserCenterUser.fromJson),
      fansLoaded: json['fansLoaded'] == true,
      books: json['books'] is Map
          ? UserCenterBooks.fromJson(
              Map<String, dynamic>.from(json['books'] as Map),
            )
          : null,
      booksLoaded: json['booksLoaded'] == true,
      selectedTab: (json['selectedTab'] as num?)?.toInt() ?? 0,
    );
  }
}

class UserCenterCache {
  UserCenterCache._();

  static const _prefix = 'user_center_profile_cache_';
  static const _tabsPrefix = 'user_center_tabs_cache_';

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

  static Future<UserCenterTabsSnapshot?> loadTabs(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_tabsPrefix$key');
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return UserCenterTabsSnapshot.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveTabs(
    String key,
    UserCenterTabsSnapshot tabs,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_tabsPrefix$key', jsonEncode(tabs.toJson()));
  }
}
