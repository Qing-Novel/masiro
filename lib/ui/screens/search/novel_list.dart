import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/bloc/screen/search/search_screen_bloc.dart';
import 'package:masiro/bloc/screen/search/search_screen_event.dart';
import 'package:masiro/bloc/screen/search/search_screen_state.dart';
import 'package:masiro/data/repository/collection_store.dart';
import 'package:masiro/data/repository/model/novel.dart';
import 'package:masiro/data/repository/novel_blacklist_store.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/easy_refresh.dart';
import 'package:masiro/misc/responsive.dart';
import 'package:masiro/misc/router.dart';
import 'package:masiro/misc/toast.dart';
import 'package:masiro/ui/widgets/desktop_wheel_edge.dart';
import 'package:masiro/ui/widgets/loading_indicator.dart';
import 'package:masiro/ui/widgets/message.dart';
import 'package:masiro/ui/widgets/novel_action_menu.dart';
import 'package:masiro/ui/widgets/novel_summary_card.dart';

class NovelList extends StatefulWidget {
  final List<Novel> novels;
  final int totalCount;

  const NovelList({
    super.key,
    required this.novels,
    required this.totalCount,
  });

  @override
  State<NovelList> createState() => _NovelListState();
}

class _NovelListState extends State<NovelList> {
  final _store = CollectionStore.instance;
  bool _autoLoading = false;
  bool _autoLoadFailed = false;
  bool _loadingMore = false;
  Completer<void>? _wheelLoadCompleter;

  late final ScrollController _scrollController;
  late final EasyRefreshController _refreshController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _refreshController = EasyRefreshController();
    _store.addListener(_onStoreChanged);
    _store.ensureLoaded();
    NovelBlacklistStore.instance.addListener(_onStoreChanged);
    unawaited(NovelBlacklistStore.instance.ensureLoaded());
  }

  Future<void> _toggleCollect(int novelId) async {
    final ok = await _store.toggle(novelId);
    if (!mounted) {
      return;
    }
    if (!ok) {
      context.localizations().operationFailed.toast();
      return;
    }
    setState(() {});
  }

  void _onStoreChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _store.removeListener(_onStoreChanged);
    NovelBlacklistStore.instance.removeListener(_onStoreChanged);
    _scrollController.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = context.localizations();
    final novels = widget.novels
        .where((novel) => !NovelBlacklistStore.instance.contains(novel.id))
        .toList();

    if (novels.isEmpty) {
      final state = context.read<SearchScreenBloc>().state;
      if (!_autoLoading &&
          !_autoLoadFailed &&
          state is SearchScreenLoadedState &&
          state.page < state.totalPages) {
        _autoLoading = true;
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          if (!mounted) {
            return;
          }
          final result = await _loadMore();
          if (!mounted) {
            return;
          }
          setState(() {
            _autoLoading = false;
            _autoLoadFailed = result == IndicatorResult.fail;
          });
        });
        return const Center(child: AppLoadingIndicator());
      }
      return Message(message: localizations.noContentMessage);
    }

    final infiniteList = GridView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: novels.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: listGridColumns(MediaQuery.sizeOf(context).width),
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        mainAxisExtent: 120,
      ),
      itemBuilder: (context, index) {
        final n = novels[index];
        return NovelSummaryCard(
          title: n.title,
          coverImage: n.coverImg,
          author: n.author,
          meta: n.lastUpdated,
          updatedAt: n.lastUpdatedTime ?? '',
          // 标题统一一行 + 省略号：大屏一行两张卡片时两行会挤爆，
          // 手机端保持一行也更整齐。
          titleMaxLines: 1,
          isCollected: _store.isLoaded ? _store.contains(n.id) : null,
          onCollectPressed: () => _toggleCollect(n.id),
          onLongPress: () => unawaited(
            showNovelActionMenu(
              context,
              novelId: n.id,
              title: n.title,
              coverUrl: n.coverImg,
              author: n.author ?? '',
            ),
          ),
          onTap: () => context.push(RoutePath.novel, extra: {'novelId': n.id}),
        );
      },
    );

    final state = context.read<SearchScreenBloc>().state;
    return DesktopWheelEdgeDetector(
      controller: _scrollController,
      canRefresh: state is SearchScreenLoadedState && state.page == 1,
      canLoadMore: true,
      onRefresh: () async {
        await _refreshController.callRefresh(
          scrollController: _scrollController,
        );
      },
      onLoadMore: _wheelLoad,
      isBusy: () => _loadingMore,
      child: EasyRefresh(
        controller: _refreshController,
        scrollController: _scrollController,
        footer: classicFooter(context),
        onLoad: _loadMore,
        child: infiniteList,
      ),
    );
  }

  Future<void> _wheelLoad() async {
    if (_loadingMore) return;
    final completer = Completer<void>();
    _wheelLoadCompleter = completer;
    try {
      await _refreshController.callLoad(
        scrollController: _scrollController,
      );
      if (!_loadingMore && !completer.isCompleted) {
        return;
      }
      if (!completer.isCompleted) {
        await completer.future.timeout(
          const Duration(seconds: 20),
          onTimeout: () {},
        );
      }
    } finally {
      if (identical(_wheelLoadCompleter, completer)) {
        _wheelLoadCompleter = null;
      }
    }
  }

  Future<IndicatorResult> _loadMore() async {
    final bloc = context.read<SearchScreenBloc>();
    final state = bloc.state;
    if (_loadingMore) {
      return IndicatorResult.none;
    }
    if (state is! SearchScreenLoadedState ||
        state.page >= state.totalPages) {
      return IndicatorResult.noMore;
    }
    _loadingMore = true;
    final completer = Completer<SearchLoadMoreResult>();
    bloc.add(SearchScreenBottomReached(completer: completer));
    late final SearchLoadMoreResult result;
    try {
      result = await completer.future;
      return switch (result) {
        SearchLoadMoreResult.success => IndicatorResult.success,
        SearchLoadMoreResult.noMore => IndicatorResult.noMore,
        SearchLoadMoreResult.failed => IndicatorResult.fail,
      };
    } finally {
      _loadingMore = false;
      final wheel = _wheelLoadCompleter;
      if (wheel != null && !wheel.isCompleted) {
        wheel.complete();
      }
    }
  }
}
