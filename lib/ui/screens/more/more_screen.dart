import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/bloc/screen/settings/settings_screen_bloc.dart';
import 'package:masiro/bloc/screen/settings/settings_screen_event.dart';
import 'package:masiro/bloc/screen/settings/settings_screen_state.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/easy_refresh.dart';
import 'package:masiro/misc/motion.dart';
import 'package:masiro/misc/ohos_window.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/responsive.dart';
import 'package:masiro/misc/router.dart';
import 'package:masiro/misc/scroll_reset_notifier.dart';
import 'package:masiro/misc/sign_in_notifier.dart';
import 'package:masiro/ui/screens/more/about_card.dart';
import 'package:masiro/ui/screens/more/accounts_card.dart';
import 'package:masiro/ui/screens/more/logout_card.dart';
import 'package:masiro/ui/screens/more/profile_card.dart';
import 'package:masiro/ui/screens/more/sign_in_card.dart';
import 'package:masiro/ui/screens/user/user_center_screen.dart';

/// 底栏「更多」页：账号相关操作，以及通往「设置」的入口。
///
/// 主题、日志等偏好项都在 [RoutePath.settings] 指向的设置页里。
class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  final _refreshController = EasyRefreshController();
  final _scrollController = ScrollController();
  final _userCenterController = UserCenterController();
  SettingsScreenBloc? _bloc;
  Future<bool>? _ohosFloatingFuture;
  Size? _ohosWindowSize;
  final _moreViewportKey = GlobalKey();
  final _moreLogoutKey = GlobalKey();
  final _moreAccountsKey = GlobalKey();
  bool _autoExpandSiteFeatures = false;
  bool _moreMeasureScheduled = false;

  @override
  void initState() {
    super.initState();
    ScrollResetNotifier.instance.register('more', _onDoubleTap);
    signInVersion.addListener(_onSignInFinished);
    profileVersion.addListener(_onSignInFinished);
  }

  void _onSignInFinished() {
    _bloc?.add(SettingsScreenProfileRefreshed());
  }

  @override
  void dispose() {
    signInVersion.removeListener(_onSignInFinished);
    profileVersion.removeListener(_onSignInFinished);
    ScrollResetNotifier.instance.unregister('more');
    _userCenterController.detach();
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// 双击「更多」：不在顶部回顶部，已在顶部刷新账号信息。
  void _onDoubleTap() {
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.animateOrJumpTo(
        context,
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
      return;
    }
    _refreshController.callRefresh();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: BlocProvider<SettingsScreenBloc>(
          create: (_) {
            final bloc = SettingsScreenBloc()
              ..add(SettingsScreenInitialized())
              ..add(SettingsScreenProfileRequested());
            _bloc = bloc;
            return bloc;
          },
          child: BlocBuilder<SettingsScreenBloc, SettingsScreenState>(
            builder: (context, state) {
              return buildScreen(context, state);
            },
          ),
        ),
      ),
    );
  }

  Widget buildScreen(BuildContext context, SettingsScreenState state) {
    final bloc = context.read<SettingsScreenBloc>();
    const spacing = 20.0;

    if (isBigScreen(context) &&
        MediaQuery.orientationOf(context) == Orientation.landscape) {
      if (isOhos) {
        final size = MediaQuery.sizeOf(context);
        if (_ohosWindowSize != size) {
          _ohosWindowSize = size;
          _ohosFloatingFuture = OhosWindow.isFloating();
        }
        return FutureBuilder<bool>(
          future: _ohosFloatingFuture,
          builder: (context, snapshot) {
            return _buildDesktopProfileLayout(
              context,
              state,
              bloc,
              tablet: !isDesktop,
              compactLandscape: snapshot.data ?? false,
            );
          },
        );
      }
      return _buildDesktopProfileLayout(context, state, bloc);
    }

    return EasyRefresh(
      controller: _refreshController,
      header: classicHeader(context),
      onRefresh: () async {
        bloc.add(SettingsScreenProfileRefreshed());
      },
      // 手机横屏：保持两列；平板/桌面这种真正的大屏：竖排单列并居中。
      child: isBigScreen(context)
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                controller: _scrollController,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 24,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ProfileCard(
                              profile: state.profile,
                              onAvatarTap: () =>
                                  context.push(RoutePath.userCenter),
                            ),
                            const SizedBox(height: spacing),
                            const SignInCard(),
                            const AccountsCard(),
                            const SiteFeaturesCard(),
                            const SettingsEntryCard(),
                            const AboutCard(),
                            const SizedBox(height: 20),
                            const LogoutCard(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          : isWideLayout(context)
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                controller: _scrollController,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 4,
                                child: ProfileCard(
                                  profile: state.profile,
                                  onAvatarTap: () =>
                                      context.push(RoutePath.userCenter),
                                ),
                              ),
                              const SizedBox(width: 20),
                              const Expanded(
                                flex: 6,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      height: 64,
                                      child: Row(
                                        children: [
                                          Expanded(child: SignInCard()),
                                          SizedBox(width: 12),
                                          Expanded(child: AccountsCard()),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 64, child: SiteFeaturesRow()),
                                    SizedBox(
                                      height: 64,
                                      child: Row(
                                        children: [
                                          Expanded(child: SettingsEntryCard()),
                                          SizedBox(width: 12),
                                          Expanded(child: AboutCard()),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 64, child: LogoutCard()),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                _scheduleMoreMeasurement();
                return ListView(
                  key: _moreViewportKey,
                  controller: _scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    ProfileCard(
                      profile: state.profile,
                      onAvatarTap: () => context.push(RoutePath.userCenter),
                    ),
                    const SizedBox(height: spacing),
                    const SignInCard(),
                    AccountsCard(key: _moreAccountsKey),
                    SiteFeaturesCard(
                      initiallyExpanded: _autoExpandSiteFeatures,
                    ),
                    const SettingsEntryCard(),
                    const AboutCard(),
                    const SizedBox(height: 20),
                    LogoutCard(key: _moreLogoutKey),
                  ],
                );
              },
            ),
    );
  }

  void _scheduleMoreMeasurement() {
    if (_moreMeasureScheduled || _autoExpandSiteFeatures) return;
    _moreMeasureScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _moreMeasureScheduled = false;
      if (!mounted) return;
      if (_scrollController.hasClients && _scrollController.offset > 1) return;
      final viewport =
          _moreViewportKey.currentContext?.findRenderObject() as RenderBox?;
      final logout =
          _moreLogoutKey.currentContext?.findRenderObject() as RenderBox?;
      final accounts =
          _moreAccountsKey.currentContext?.findRenderObject() as RenderBox?;
      if (viewport == null || logout == null || accounts == null) return;
      final viewportBottom =
          viewport.localToGlobal(Offset(0, viewport.size.height)).dy;
      final logoutBottom =
          logout.localToGlobal(Offset(0, logout.size.height)).dy;
      final blank = viewportBottom - logoutBottom;
      final rowHeight = accounts.size.height;
      if (blank > rowHeight * 2) {
        setState(() => _autoExpandSiteFeatures = true);
      }
    });
  }

  Widget _buildDesktopProfileLayout(
    BuildContext context,
    SettingsScreenState state,
    SettingsScreenBloc bloc, {
    bool tablet = false,
    bool compactLandscape = false,
  }) {
    final localizations = context.localizations();

    Widget buildLeft({double? height}) {
      Widget child = UserCenterScreen(
        embedded: true,
        controller: _userCenterController,
        cacheKey: state.profile?.id.toString() ?? 'self',
      );
      if (height != null) {
        child = SizedBox(height: height, child: child);
      }
      return child;
    }

    Widget buildRightColumn({
      required bool fillHeight,
      bool scrollCards = false,
    }) {
      final cards = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SignInCard(),
          const SizedBox(height: 12),
          const AccountsCard(),
          const SizedBox(height: 12),
          _SiteFeatureRowCard(
            icon: Icons.emoji_events_outlined,
            label: '排行榜',
            onTap: () => _showRankingMenu(context),
          ),
          const SizedBox(height: 12),
          _SiteFeatureRowCard(
            icon: Icons.casino_outlined,
            label: '扭蛋',
            onTap: () => _showGachaMenu(context),
          ),
          const SizedBox(height: 12),
          const SettingsEntryCard(),
          const SizedBox(height: 12),
          const AboutCard(),
          const SizedBox(height: 20),
          const LogoutCard(),
        ],
      );
      final body = fillHeight
          ? (scrollCards
              ? NotificationListener<OverscrollNotification>(
                  onNotification: (notification) {
                    if (notification.overscroll < 0 &&
                        notification.metrics.pixels <=
                            notification.metrics.minScrollExtent) {
                      unawaited(_refreshController.callRefresh());
                      return true;
                    }
                    return false;
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    child: Center(child: cards),
                  ),
                )
              : Center(child: cards))
          : Align(
              alignment: Alignment.topCenter,
              heightFactor: 1,
              child: cards,
            );
      final topActions = SizedBox(
        height: 48,
        child: Align(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: localizations.myItems,
                onPressed: _userCenterController.openMyCenterMenu,
                icon: const Icon(Icons.inventory_2_outlined),
              ),
              IconButton(
                tooltip: localizations.myApplications,
                onPressed: _userCenterController.openApplicationsMenu,
                icon: const Icon(Icons.assignment_outlined),
              ),
              IconButton(
                tooltip: '个人设置',
                onPressed: _userCenterController.openSettings,
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
        ),
      );
      return Column(
        mainAxisSize: fillHeight ? MainAxisSize.max : MainAxisSize.min,
        children: [
          topActions,
          if (fillHeight) Expanded(child: body) else body,
        ],
      );
    }

    Widget buildContent({
      required bool fillRight,
      double? leftHeight,
      double? leftWidth,
      double? rightWidth,
    }) {
      final left = buildLeft(height: leftHeight);
      final leftWidget = leftWidth == null
          ? Expanded(flex: 6, child: left)
          : SizedBox(width: leftWidth, child: left);
      final right = buildRightColumn(fillHeight: fillRight);
      final rightWidget = rightWidth == null
          ? Expanded(flex: 4, child: right)
          : SizedBox(width: rightWidth, child: right);
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          leftWidget,
          const SizedBox(width: 24),
          rightWidget,
        ],
      );
    }

    // 平板正常横屏：页面保持固定内容高度，只支持下拉刷新，不允许整页滚动。
    if (tablet && !compactLandscape) {
      return EasyRefresh(
        controller: _refreshController,
        header: classicHeader(context),
        onRefresh: () async {
          await _userCenterController.refresh();
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontal =
                (constraints.maxWidth * 0.02).clamp(24.0, 48.0).toDouble();
            const vertical = 16.0;
            final viewportHeight = constraints.hasBoundedHeight
                ? constraints.maxHeight
                : 600.0;
            final contentWidth = constraints.maxWidth - horizontal * 2;
            final leftWidth = (contentWidth - 24) * 0.6;
            final rightWidth = contentWidth - 24 - leftWidth;
            final contentHeight = viewportHeight - vertical * 2;
            final left = NotificationListener<OverscrollNotification>(
              onNotification: (notification) {
                if (notification.overscroll < 0 &&
                    notification.metrics.pixels <=
                        notification.metrics.minScrollExtent) {
                  unawaited(_refreshController.callRefresh());
                }
                return false;
              },
              child: SizedBox(
                width: leftWidth,
                height: contentHeight,
                child: buildLeft(),
              ),
            );
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontal,
                  vertical,
                  horizontal,
                  vertical,
                ),
                child: SizedBox(
                  height: contentHeight,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      left,
                      const SizedBox(width: 24),
                      SizedBox(
                        width: rightWidth,
                        height: contentHeight,
                        child: buildRightColumn(
                          fillHeight: true,
                          scrollCards: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    return EasyRefresh(
      controller: _refreshController,
      header: classicHeader(context),
      onRefresh: () async {
        await _userCenterController.refresh();
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (compactLandscape) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: SizedBox(
                    width: constraints.maxWidth -
                        2 *
                            (constraints.maxWidth * 0.04)
                                .clamp(20.0, 80.0)
                                .toDouble(),
                    height: constraints.maxHeight,
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                        width: 1000,
                        height: 640,
                        child: buildContent(fillRight: true),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          if (!tablet) {
            // 桌面保持原有 92% 外框 + FittedBox 缩放，不做改动。
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: SizedBox(
                    width: constraints.maxWidth * 0.92,
                    height: constraints.maxHeight * 0.92,
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                        width: 1200,
                        height: 640,
                        child: buildContent(fillRight: true),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          // 平板正常横屏：单一外层滚动，右侧不单独滚动；左侧 Tab 仍可滚动。
          final horizontal =
              (constraints.maxWidth * 0.02).clamp(24.0, 48.0).toDouble();
          const vertical = 16.0;
          final viewportHeight = constraints.hasBoundedHeight
              ? constraints.maxHeight
              : 600.0;
          final contentWidth = constraints.maxWidth - horizontal * 2;
          final leftWidth = (contentWidth - 24) * 0.6;
          final rightWidth = contentWidth - 24 - leftWidth;
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                horizontal,
                vertical,
                horizontal,
                vertical,
              ),
              child: buildContent(
                fillRight: false,
                leftHeight: viewportHeight - vertical * 2,
                leftWidth: leftWidth,
                rightWidth: rightWidth,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// 竖屏/大屏竖向：折叠的站点功能入口。
class SiteFeaturesCard extends StatefulWidget {
  const SiteFeaturesCard({super.key, this.initiallyExpanded = false});

  final bool initiallyExpanded;

  @override
  State<SiteFeaturesCard> createState() => _SiteFeaturesCardState();
}

class _SiteFeaturesCardState extends State<SiteFeaturesCard> {
  late bool _expanded = widget.initiallyExpanded;

  @override
  void didUpdateWidget(covariant SiteFeaturesCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initiallyExpanded != widget.initiallyExpanded) {
      _expanded = widget.initiallyExpanded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            leading: const Icon(Icons.widgets_outlined),
            title: const Text('站点功能'),
            trailing: Icon(
              _expanded
                  ? Icons.expand_less_rounded
                  : Icons.expand_more_rounded,
            ),
            onTap: () => setState(() => _expanded = !_expanded),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.emoji_events_outlined),
              title: const Text('排行榜'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showRankingMenu(context),
            ),
            const Divider(height: 1, indent: 20, endIndent: 20),
            ListTile(
              leading: const Icon(Icons.casino_outlined),
              title: const Text('扭蛋'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showGachaMenu(context),
            ),
          ],
        ],
      ),
    );
  }
}

/// 手机横屏分支：两张独立入口卡片，和设置/关于保持同一卡片风格。
class SiteFeaturesRow extends StatelessWidget {
  const SiteFeaturesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SiteFeatureRowCard(
            icon: Icons.emoji_events_outlined,
            label: '排行榜',
            onTap: () => _showRankingMenu(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SiteFeatureRowCard(
            icon: Icons.casino_outlined,
            label: '扭蛋',
            onTap: () => _showGachaMenu(context),
          ),
        ),
      ],
    );
  }
}

/// 按 Material 3 单行 ListTile 的几何尺寸显式排版：
/// 左 16、图标 24、间距 16、标题、箭头 24、右 24。
class _SiteFeatureRowCard extends StatelessWidget {
  const _SiteFeatureRowCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = Theme.of(context).colorScheme.onSurfaceVariant;
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 24),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  child: Icon(icon, size: 24, color: iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 24,
                  color: iconColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showRankingMenu(BuildContext context) async {
  const items = <_SiteFeatureItem>[
    _SiteFeatureItem('小说排行', '${RoutePath.ranking}?type=novel'),
    _SiteFeatureItem('论坛排行', '${RoutePath.ranking}?type=forum'),
    _SiteFeatureItem('翻译排行', '${RoutePath.ranking}?type=translator'),
    _SiteFeatureItem('作者排行', '${RoutePath.ranking}?type=author'),
    _SiteFeatureItem('爱抖露榜', '${RoutePath.ranking}?type=idol'),
    _SiteFeatureItem('土豪榜', '${RoutePath.ranking}?type=tycoon'),
    _SiteFeatureItem('负豪榜', '${RoutePath.ranking}?type=negative'),
    _SiteFeatureItem('战斗榜', '${RoutePath.ranking}?type=battle'),
  ];
  await _showSiteFeatureMenu(context, title: '排行榜', items: items);
}

Future<void> _showGachaMenu(BuildContext context) async {
  const items = <_SiteFeatureItem>[
    _SiteFeatureItem('蛋池', RoutePath.gacha),
    _SiteFeatureItem('扭蛋记录', RoutePath.gachaRecords),
    _SiteFeatureItem('祈愿池', RoutePath.wishing),
    _SiteFeatureItem('祈愿记录', RoutePath.wishingRecords),
    _SiteFeatureItem('道具商城', '${RoutePath.shop}?type=item'),
    _SiteFeatureItem('样式商城', '${RoutePath.shop}?type=style'),
  ];
  await _showSiteFeatureMenu(context, title: '扭蛋', items: items);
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
                title: Text(item.label),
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
  const _SiteFeatureItem(this.label, this.target);

  final String label;
  final String target;
}

/// 通往设置页的入口。
class SettingsEntryCard extends StatelessWidget {
  const SettingsEntryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = context.localizations();

    return Card(
      clipBehavior: Clip.hardEdge,
      child: ListTile(
        onTap: () => context.push(RoutePath.settings),
        leading: const Icon(Icons.settings_outlined),
        title: Text(localizations.settings),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
