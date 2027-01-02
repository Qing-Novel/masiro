import 'package:flutter/widgets.dart';
import 'package:masiro/misc/hds_nav_service.dart';

/// 与 Pixez 相同的路由栈监听：只有主界面在最上层（深度 0）时显示 HDS。
class HdsShellBarsObserver extends NavigatorObserver {
  int _routeDepth = 0;

  void _sync() {
    HdsNavService.instance.setRouteDepth(_routeDepth);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute != null) _routeDepth++;
    _sync();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (_routeDepth > 0) _routeDepth--;
    _sync();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute == null) {
      _routeDepth = 0;
    } else if (_routeDepth > 0) {
      _routeDepth--;
    }
    _sync();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _sync();
  }
}
