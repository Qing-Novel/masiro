/// 排行榜类型。endpoint 是站点 /admin/ 下的页面路径。
enum RankingCategory {
  novel(endpoint: 'novelRank'),
  forum(endpoint: 'forumRank'),
  translator(endpoint: 'translatorRank'),
  author(endpoint: 'authorRank'),
  idol(endpoint: 'aidoruRank'),
  tycoon(endpoint: 'tuhaoRank'),
  negative(endpoint: 'fuhaoRank'),
  battle(endpoint: 'guguRank');

  const RankingCategory({required this.endpoint});

  final String endpoint;

  String get url => 'https://masiro.me/admin/$endpoint';

  static RankingCategory? fromEndpoint(String value) {
    for (final category in values) {
      if (category.endpoint == value || category.url == value) {
        return category;
      }
    }
    return null;
  }
}
