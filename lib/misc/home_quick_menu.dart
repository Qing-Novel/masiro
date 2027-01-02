import 'package:masiro/data/repository/model/novel_filter.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/misc/router.dart';

export 'package:masiro/misc/home_quick_menu_ids.dart';

enum HomeQuickMenuActionType {
  navigate,
  search,
  manualSignIn,
  discover,
}

class HomeQuickMenuAction {
  const HomeQuickMenuAction({
    required this.id,
    this.type = HomeQuickMenuActionType.navigate,
    this.route,
    this.filter,
  });

  final String id;
  final HomeQuickMenuActionType type;
  final String? route;
  final NovelFilter? filter;
}

/// 站点快捷菜单的完整入口清单，顺序与站点自定义页一致。
const List<HomeQuickMenuAction> homeQuickMenuActions = <HomeQuickMenuAction>[
  HomeQuickMenuAction(
    id: 'discover',
    type: HomeQuickMenuActionType.discover,
  ),
  HomeQuickMenuAction(
    id: 'announcements',
    route: RoutePath.announcements,
  ),
  HomeQuickMenuAction(
    id: 'allNovels',
    type: HomeQuickMenuActionType.search,
    route: RoutePath.search,
  ),
  HomeQuickMenuAction(
    id: 'translated',
    type: HomeQuickMenuActionType.search,
    route: RoutePath.search,
    filter: NovelFilter(original: false),
  ),
  HomeQuickMenuAction(
    id: 'original',
    type: HomeQuickMenuActionType.search,
    route: RoutePath.search,
    filter: NovelFilter(original: true),
  ),
  HomeQuickMenuAction(id: 'forum', route: RoutePath.forum),
  HomeQuickMenuAction(
    id: 'novelRanking',
    route: '${RoutePath.ranking}?type=novel',
  ),
  HomeQuickMenuAction(
    id: 'forumRanking',
    route: '${RoutePath.ranking}?type=forum',
  ),
  HomeQuickMenuAction(
    id: 'translatorRanking',
    route: '${RoutePath.ranking}?type=translator',
  ),
  HomeQuickMenuAction(
    id: 'authorRanking',
    route: '${RoutePath.ranking}?type=author',
  ),
  HomeQuickMenuAction(
    id: 'idolRanking',
    route: '${RoutePath.ranking}?type=idol',
  ),
  HomeQuickMenuAction(
    id: 'tycoonRanking',
    route: '${RoutePath.ranking}?type=tycoon',
  ),
  HomeQuickMenuAction(
    id: 'negativeRanking',
    route: '${RoutePath.ranking}?type=negative',
  ),
  HomeQuickMenuAction(
    id: 'battleRanking',
    route: '${RoutePath.ranking}?type=battle',
  ),
  HomeQuickMenuAction(
    id: 'userCenter',
    route: RoutePath.userCenter,
  ),
  HomeQuickMenuAction(
    id: 'novelFavorites',
    route: '${RoutePath.favorites}?page=0',
  ),
  HomeQuickMenuAction(
    id: 'forumFavorites',
    route: '${RoutePath.favorites}?page=1',
  ),
  HomeQuickMenuAction(
    id: 'readerSettings',
    route: RoutePath.readerSettings,
  ),
  HomeQuickMenuAction(
    id: 'myItems',
    route: RoutePath.myItems,
  ),
  HomeQuickMenuAction(
    id: 'myStyles',
    route: RoutePath.myStyles,
  ),
  HomeQuickMenuAction(
    id: 'itemAuction',
    route: RoutePath.itemAuction,
  ),
  HomeQuickMenuAction(
    id: 'styleAuction',
    route: RoutePath.styleAuction,
  ),
  HomeQuickMenuAction(id: 'gacha', route: RoutePath.gacha),
  HomeQuickMenuAction(
    id: 'gachaRecords',
    route: RoutePath.gachaRecords,
  ),
  HomeQuickMenuAction(
    id: 'wishing',
    route: RoutePath.wishing,
  ),
  HomeQuickMenuAction(
    id: 'wishingRecords',
    route: RoutePath.wishingRecords,
  ),
  HomeQuickMenuAction(
    id: 'itemShop',
    route: '${RoutePath.shop}?type=item',
  ),
  HomeQuickMenuAction(
    id: 'styleShop',
    route: '${RoutePath.shop}?type=style',
  ),
  HomeQuickMenuAction(
    id: 'authApply',
    route: RoutePath.authApply,
  ),
  HomeQuickMenuAction(
    id: 'novelApply',
    route: RoutePath.novelApply,
  ),
  HomeQuickMenuAction(
    id: 'forumApply',
    route: RoutePath.forumApply,
  ),
  HomeQuickMenuAction(
    id: 'unsealApply',
    route: RoutePath.unsealApply,
  ),
  HomeQuickMenuAction(
    id: 'myReports',
    route: RoutePath.myReports,
  ),
  HomeQuickMenuAction(
    id: 'signIn',
    type: HomeQuickMenuActionType.manualSignIn,
  ),
];

/// 站点功能入口的名称；[id] 是 [HomeQuickMenuAction.id]。
String siteFeatureLabel(AppLocalizations l, String id) => switch (id) {
      'discover' => l.discover,
      'announcements' => l.announcement,
      'allNovels' => l.allNovels,
      'translated' => l.lightNovels,
      'original' => l.originalBook,
      'forum' => l.forum,
      'novelRanking' => l.rankingNovel,
      'forumRanking' => l.rankingForum,
      'translatorRanking' => l.rankingTranslator,
      'authorRanking' => l.rankingAuthor,
      'idolRanking' => l.rankingIdol,
      'tycoonRanking' => l.rankingTycoon,
      'negativeRanking' => l.rankingNegative,
      'battleRanking' => l.rankingBattle,
      'userCenter' => l.profile,
      'gacha' => l.gachaPool,
      'gachaRecords' => l.gachaRecords,
      'wishing' => l.wishingPool,
      'wishingRecords' => l.wishingRecords,
      'itemShop' => l.shopItems,
      'styleShop' => l.shopStyles,
      'novelFavorites' => l.novelFavorites,
      'forumFavorites' => l.forumFavorites,
      'readerSettings' => l.readerSettings,
      'myItems' => l.myItems,
      'myStyles' => l.myStyles,
      'itemAuction' => l.itemAuction,
      'styleAuction' => l.styleAuction,
      'authApply' => l.authApply,
      'novelApply' => l.novelApply,
      'forumApply' => l.forumApply,
      'unsealApply' => l.unsealApply,
      'myReports' => l.myReports,
      'signIn' => l.signIn,
      _ => id,
    };
