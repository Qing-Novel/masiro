import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:masiro/di/get_it.dart';
import 'package:masiro/misc/platform.dart';

/// 桌面端在滚动到顶部/底部后继续滚轮，触发刷新或加载更多。
class DesktopWheelEdgeDetector extends StatefulWidget {
  const DesktopWheelEdgeDetector({
    super.key,
    required this.controller,
    required this.child,
    this.onRefresh,
    this.onLoadMore,
    this.canLoadMore = false,
    this.canRefresh = true,
    this.isBusy,
  });

  final ScrollController? controller;
  final Widget child;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoadMore;
  final bool canLoadMore;
  final bool canRefresh;
  final bool Function()? isBusy;

  @override
  State<DesktopWheelEdgeDetector> createState() =>
      _DesktopWheelEdgeDetectorState();
}

class _DesktopWheelEdgeDetectorState
    extends State<DesktopWheelEdgeDetector> {
  bool _busy = false;
  DateTime _lastTrigger = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onGlobalPointerSignal);
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter
        .removeGlobalRoute(_onGlobalPointerSignal);
    super.dispose();
  }

  void _log(String source, PointerScrollEvent event, String? route) {
    final controller = widget.controller;
    final position =
        controller != null && controller.hasClients ? controller.position : null;
    final metrics = position == null || !position.hasContentDimensions
        ? 'attached=no'
        : 'pixels=${position.pixels.toStringAsFixed(1)} '
            'min=${position.minScrollExtent.toStringAsFixed(1)} '
            'max=${position.maxScrollExtent.toStringAsFixed(1)} '
            'viewport=${position.viewportDimension.toStringAsFixed(1)}';
    getIt<Logger>().i(
      'wheel-edge source=$source route=${route ?? 'unknown'} '
      'desktop=$isDesktop ohos=$isOhos delta=${event.scrollDelta.dy} '
      '$metrics canRefresh=${widget.canRefresh} '
      'canLoadMore=${widget.canLoadMore} busy=$_busy',
    );
  }

  void _onGlobalPointerSignal(PointerEvent event) {
    if (event is! PointerScrollEvent || !mounted) return;
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return;
    _log('global', event, route?.settings.name);
  }

  Future<void> _trigger(
    Future<void> Function() action, {
    required String kind,
    String? route,
  }) async {
    if (_busy) return;
    final now = DateTime.now();
    if (now.difference(_lastTrigger) < const Duration(milliseconds: 700)) {
      return;
    }
    if (mounted) {
      setState(() => _busy = true);
    } else {
      _busy = true;
    }
    _lastTrigger = now;
    getIt<Logger>().i('wheel-edge execute $kind route=${route ?? 'unknown'}');
    try {
      await action();
    } catch (_) {
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      } else {
        _busy = false;
      }
    }
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final route = ModalRoute.of(context);
    _log('local', event, route?.settings.name);
    final controller = widget.controller;
    if (controller == null || !controller.hasClients) return;
    final position = controller.position;
    if (!position.hasContentDimensions) return;
    final delta = event.scrollDelta.dy;
    final atTop = position.pixels <= position.minScrollExtent + 8;
    final atBottom = position.pixels >= position.maxScrollExtent - 8;
    if (widget.isBusy?.call() ?? false) return;
    if (delta < 0 && atTop && widget.canRefresh) {
      final refresh = widget.onRefresh;
      if (refresh != null) {
        unawaited(_trigger(refresh, kind: 'refresh', route: route?.settings.name));
      }
    } else if (delta > 0 && atBottom && widget.canLoadMore) {
      final loadMore = widget.onLoadMore;
      if (loadMore != null) {
        unawaited(_trigger(loadMore, kind: 'loadMore', route: route?.settings.name));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.controller == null) return widget.child;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerSignal: _onPointerSignal,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            final route = ModalRoute.of(context);
            final controller = widget.controller;
            final position = controller != null && controller.hasClients
                ? controller.position
                : null;
            if (position != null && position.hasContentDimensions) {
              getIt<Logger>().i(
                'wheel-edge scroll-end route=${route?.settings.name} '
                'pixels=${position.pixels.toStringAsFixed(1)} '
                'max=${position.maxScrollExtent.toStringAsFixed(1)}',
              );
            }
          }
          return false;
        },
        child: AbsorbPointer(
          absorbing: _busy,
          child: widget.child,
        ),
      ),
    );
  }
}
