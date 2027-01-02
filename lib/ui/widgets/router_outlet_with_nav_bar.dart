import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/misc/back_exit_handler.dart';
import 'package:masiro/misc/deep_link_handler.dart';
import 'package:masiro/misc/favorites_revisit_notifier.dart';
import 'package:masiro/misc/hds_nav_service.dart';
import 'package:masiro/misc/home_revisit_notifier.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/responsive.dart';
import 'package:masiro/misc/router.dart';
import 'package:masiro/misc/tray_icon.dart';
import 'package:masiro/ui/widgets/adaptive_status_bar_style.dart';
import 'package:masiro/ui/widgets/nav_bar.dart';

bool _systemTrayInitialized = false;

class RouterOutletWithNavBar extends StatefulWidget {
  const RouterOutletWithNavBar({required this.child, super.key});

  /// The widget to display in the body of the Scaffold.
  final Widget child;

  @override
  State<RouterOutletWithNavBar> createState() => _RouterOutletWithNavBarState();
}

class _RouterOutletWithNavBarState extends State<RouterOutletWithNavBar>
    with RouteAware {
  String? _lastPath;
  ModalRoute<void>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is ModalRoute<void> && !identical(route, _route)) {
      if (_route != null) {
        appRouteObserver.unsubscribe(this);
      }
      _route = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void didPushNext() {
    HdsNavService.instance.setVisible(false);
  }

  @override
  void didPopNext() {
    final wide = isDesktop || isWideLayout(context);
    HdsNavService.instance.setVisible(
      isMobilePhone && !wide && isOhos &&
          HdsNavService.instance.supported &&
          HdsNavService.instance.enabled,
    );
  }

  @override
  void dispose() {
    if (_route != null) {
      appRouteObserver.unsubscribe(this);
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initSystemTray();
    registerBackHandler();
    registerDeepLinkHandler();
  }

  int _selectedTabForLocation(String path) {
    if (path.startsWith(RoutePath.home)) return 0;
    if (path.startsWith(RoutePath.forum)) return 1;
    if (path.startsWith(RoutePath.favorites)) return 2;
    if (path.startsWith(RoutePath.more)) return 3;
    return -1;
  }

  @override
  Widget build(BuildContext context) {
    // 从详情/阅读等页面返回首页时也触发一次「回访」，交给首页按频率决定刷新。
    final path = GoRouterState.of(context).uri.path;
    if (_lastPath != null && _lastPath != path) {
      if (path == RoutePath.home) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => notifyHomeRevisited(),
        );
      } else if (path == RoutePath.favorites) {
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => notifyFavoritesRevisited(),
        );
      }
    }
    _lastPath = path;

    shellContext = context;
    final wide = isDesktop || isWideLayout(context);
    final useHdsNav = isMobilePhone && !wide && isOhos &&
        HdsNavService.instance.supported &&
        HdsNavService.instance.enabled;
    HdsNavService.instance.hostVisible = useHdsNav;
    final currentTab = _selectedTabForLocation(path);
    final scheme = Theme.of(context).colorScheme;
    unawaited(
      HdsNavService.instance.setTheme(
        primary: scheme.primary,
        unselected: scheme.onSurfaceVariant,
        surface: scheme.surface.withAlpha(0xCC),
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HdsNavService.instance.setVisible(useHdsNav);
      if (currentTab >= 0) {
        HdsNavService.instance.setSelected(currentTab);
      }
    });
    return Scaffold(
      bottomNavigationBar:
          useHdsNav ? null : (isMobilePhone && !wide ? const NavBar() : null),
      body: wide
          ? Row(
              children: [
                const NavBar(),
                const VerticalDivider(
                  thickness: 0.0,
                  width: 1.0,
                ),
                Expanded(child: Center(child: widget.child)),
              ],
            )
          : Column(
              children: [
                const AdaptiveStatusBarStyle(),
                Expanded(child: widget.child),
              ],
            ),
    );
  }

  void _initSystemTray() {
    if (!isDesktop) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_systemTrayInitialized) {
        return;
      }
      initSystemTray(context);
      _systemTrayInitialized = true;
    });
  }
}
