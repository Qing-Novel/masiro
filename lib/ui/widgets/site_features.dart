import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/home_quick_menu.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/responsive.dart';
import 'package:masiro/misc/router.dart';

/// 侧边导航栏放得下时，站点功能（排行榜、扭蛋）直接显示在导航栏里，
/// 「更多」页就不再重复列出。
bool railShowsSiteFeatures(BuildContext context) {
  if (!isDesktop && !isWideLayout(context)) {
    return false;
  }
  final height =
      MediaQuery.sizeOf(context).height - MediaQuery.paddingOf(context).top;
  // 头像 64，六个入口各约 80；字体放大时每个入口的文字也会变高。
  final label = MediaQuery.textScalerOf(context).scale(16);
  return height >= 64 + 6 * (64 + label);
}

Future<void> showRankingMenu(BuildContext context) async {
  const items = <_SiteFeatureItem>[
    _SiteFeatureItem('novelRanking', '${RoutePath.ranking}?type=novel'),
    _SiteFeatureItem('forumRanking', '${RoutePath.ranking}?type=forum'),
    _SiteFeatureItem('translatorRanking', '${RoutePath.ranking}?type=translator'),
    _SiteFeatureItem('authorRanking', '${RoutePath.ranking}?type=author'),
    _SiteFeatureItem('idolRanking', '${RoutePath.ranking}?type=idol'),
    _SiteFeatureItem('tycoonRanking', '${RoutePath.ranking}?type=tycoon'),
    _SiteFeatureItem('negativeRanking', '${RoutePath.ranking}?type=negative'),
    _SiteFeatureItem('battleRanking', '${RoutePath.ranking}?type=battle'),
  ];
  await _showSiteFeatureMenu(context, title: context.localizations().siteRanking, items: items);
}

Future<void> showGachaMenu(BuildContext context) async {
  const items = <_SiteFeatureItem>[
    _SiteFeatureItem('gacha', RoutePath.gacha),
    _SiteFeatureItem('gachaRecords', RoutePath.gachaRecords),
    _SiteFeatureItem('wishing', RoutePath.wishing),
    _SiteFeatureItem('wishingRecords', RoutePath.wishingRecords),
    _SiteFeatureItem('itemShop', '${RoutePath.shop}?type=item'),
    _SiteFeatureItem('styleShop', '${RoutePath.shop}?type=style'),
  ];
  await _showSiteFeatureMenu(context, title: context.localizations().siteGacha, items: items);
}

Future<void> _showSiteFeatureMenu(
  BuildContext context, {
  required String title,
  required List<_SiteFeatureItem> items,
}) async {
  final selected = await showModalBottomSheet<_SiteFeatureItem>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: 8),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Text(
                title,
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
            ),
            for (final item in items)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                title: Text(
                  siteFeatureLabel(sheetContext.localizations(), item.id),
                ),
                onTap: () => Navigator.of(sheetContext).pop(item),
              ),
          ],
        ),
      );
    },
  );
  if (selected != null && context.mounted) {
    await context.push(selected.target);
  }
}

class _SiteFeatureItem {
  const _SiteFeatureItem(this.id, this.target);

  final String id;
  final String target;
}
