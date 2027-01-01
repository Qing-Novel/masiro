import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/data/network/failure_mapper.dart';
import 'package:masiro/data/repository/masiro_repository.dart';
import 'package:masiro/data/repository/model/novel.dart';
import 'package:masiro/di/get_it.dart';
import 'package:masiro/misc/router.dart';
import 'package:masiro/misc/responsive.dart';
import 'package:masiro/ui/widgets/error_message.dart';
import 'package:masiro/ui/widgets/loading_indicator.dart';
import 'package:masiro/ui/widgets/novel_summary_card.dart';

/// 作者/翻译索引页：按站点 novelIndex 的 author/translator 筛选。
class NovelIndexScreen extends StatefulWidget {
  const NovelIndexScreen({
    super.key,
    required this.title,
    this.author,
    this.translator,
  });

  final String title;
  final String? author;
  final String? translator;

  @override
  State<NovelIndexScreen> createState() => _NovelIndexScreenState();
}

class _NovelIndexScreenState extends State<NovelIndexScreen> {
  final _controller = ScrollController();
  final List<Novel> _novels = <Novel>[];
  int _page = 0;
  int _totalPages = 0;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
    unawaited(_load(reset: true));
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_controller.hasClients ||
        _loading ||
        _page >= _totalPages ||
        _controller.position.pixels <
            _controller.position.maxScrollExtent - 360) {
      return;
    }
    unawaited(_load());
  }

  Future<void> _load({bool reset = false}) async {
    if (_loading) return;
    setState(() {
      _loading = true;
      if (reset) {
        _error = null;
      }
    });
    try {
      final result = await getIt<MasiroRepository>().searchNovels(
        page: reset ? 1 : _page + 1,
        author: widget.author,
        translator: widget.translator,
      );
      if (!mounted) return;
      setState(() {
        if (reset) {
          _novels
            ..clear()
            ..addAll(result.data);
        } else {
          _novels.addAll(result.data);
        }
        _page = result.page;
        _totalPages = result.totalPages;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: _novels.isEmpty && _loading
            ? const Center(child: AppLoadingIndicator())
            : _novels.isEmpty && _error != null
                ? ErrorMessage(failure: toFailure(_error!))
                : GridView.builder(
                    controller: _controller,
                    padding: const EdgeInsets.all(10),
                    itemCount: _novels.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: listGridColumns(
                        MediaQuery.sizeOf(context).width,
                      ),
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      mainAxisExtent: 120,
                    ),
                    itemBuilder: (context, index) {
                      final novel = _novels[index];
                      return NovelSummaryCard(
                        title: novel.title,
                        coverImage: novel.coverImg,
                        author: novel.author,
                        meta: novel.lastUpdated,
                        updatedAt: novel.lastUpdatedTime ?? '',
                        titleMaxLines: 1,
                        onTap: () => context.push(
                          RoutePath.novel,
                          extra: {'novelId': novel.id},
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
