import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
  });

  final ScrollController? controller;
  final Widget child;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoadMore;
  final bool canLoadMore;
  final bool canRefresh;

  @override
  State<DesktopWheelEdgeDetector> createState() =>
      _DesktopWheelEdgeDetectorState();
}

class _DesktopWheelEdgeDetectorState
    extends State<DesktopWheelEdgeDetector> {
  bool _busy = false;
  DateTime _lastTrigger = DateTime.fromMillisecondsSinceEpoch(0);

  Future<void> _trigger(Future<void> Function() action) async {
    if (_busy) return;
    final now = DateTime.now();
    if (now.difference(_lastTrigger) < const Duration(milliseconds: 700)) {
      return;
    }
    _busy = true;
    _lastTrigger = now;
    try {
      await action();
    } catch (_) {
    } finally {
      _busy = false;
    }
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final controller = widget.controller;
    if (controller == null || !controller.hasClients) return;
    final position = controller.position;
    if (!position.hasContentDimensions) return;
    final delta = event.scrollDelta.dy;
    final atTop = position.pixels <= position.minScrollExtent + 8;
    final atBottom = position.pixels >= position.maxScrollExtent - 8;
    if (delta < 0 && atTop && widget.canRefresh) {
      debugPrint(
        'wheel edge refresh pixels=${position.pixels} '
        'min=${position.minScrollExtent} canRefresh=${widget.canRefresh}',
      );
      final refresh = widget.onRefresh;
      if (refresh != null) unawaited(_trigger(refresh));
    } else if (delta > 0 && atBottom && widget.canLoadMore) {
      debugPrint(
        'wheel edge loadMore pixels=${position.pixels} '
        'max=${position.maxScrollExtent} canLoadMore=${widget.canLoadMore}',
      );
      final loadMore = widget.onLoadMore;
      if (loadMore != null) unawaited(_trigger(loadMore));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isDesktop || widget.controller == null) return widget.child;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerSignal: _onPointerSignal,
      child: widget.child,
    );
  }
}
