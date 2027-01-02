import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/data/repository/novel_blacklist_store.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/motion.dart';
import 'package:masiro/misc/offline_download.dart';
import 'package:masiro/misc/router.dart';
import 'package:masiro/ui/widgets/cached_image.dart';
import 'package:masiro/ui/widgets/loading_indicator.dart';

/// 下载管理页：正在下载 / 已下载。
class DownloadManagerScreen extends StatefulWidget {
  const DownloadManagerScreen({super.key});

  @override
  State<DownloadManagerScreen> createState() => _DownloadManagerScreenState();
}

class _DownloadManagerScreenState extends State<DownloadManagerScreen> {
  final _manager = OfflineDownloadManager.instance;

  @override
  void initState() {
    super.initState();
    NovelBlacklistStore.instance.addListener(_onBlacklistChanged);
    unawaited(NovelBlacklistStore.instance.ensureLoaded());
    unawaited(_load());
  }

  Future<void> _load() async {
    await _manager.ensureLoaded();
    if (mounted) {
      setState(() {});
    }
  }

  List<OfflineDownloadTask> _visible(List<OfflineDownloadTask> tasks) => tasks
      .where((task) => !NovelBlacklistStore.instance.contains(task.novelId))
      .toList();

  Widget _tab(String label, int count) =>
      Tab(text: count == 0 ? label : '$label ($count)');

  void _onBlacklistChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    NovelBlacklistStore.instance.removeListener(_onBlacklistChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_manager.loaded) {
      return Scaffold(
        appBar: AppBar(title: Text(context.localizations().download)),
        body: const Center(child: AppLoadingIndicator()),
      );
    }
    return DefaultTabController(
      animationDuration: tabAnimationDuration(context),
      length: 2,
      // 没有正在下载的任务时直接看「已下载」。
      initialIndex: _visible(_manager.activeTasks).isEmpty ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          title: Text(context.localizations().download),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kTextTabBarHeight),
            child: AnimatedBuilder(
              animation: _manager,
              builder: (context, _) => TabBar(
                tabs: [
                  _tab(context.localizations().downloadsActive, _visible(_manager.activeTasks).length),
                  _tab(context.localizations().chapterDownloaded, _visible(_manager.completedTasks).length),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            AnimatedBuilder(
              animation: _manager,
              builder: (context, _) => _buildActive(context),
            ),
            AnimatedBuilder(
              animation: _manager,
              builder: (context, _) => _buildCompleted(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActive(BuildContext context) {
    if (!_manager.loaded) {
      return const Center(child: AppLoadingIndicator());
    }
    final tasks = _visible(_manager.activeTasks);
    if (tasks.isEmpty) {
      return _empty(
        icon: Icons.cloud_download_outlined,
        text: context.localizations().downloadsNoActive,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: tasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) => _activeCard(context, tasks[index]),
    );
  }

  Widget _buildCompleted(BuildContext context) {
    if (!_manager.loaded) {
      return const Center(child: AppLoadingIndicator());
    }
    final tasks = _visible(_manager.completedTasks);
    if (tasks.isEmpty) {
      return _empty(
        icon: Icons.download_done_rounded,
        text: context.localizations().downloadsNoFinished,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: tasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) => _completedCard(context, tasks[index]),
    );
  }

  Widget _empty({required IconData icon, required String text}) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(height: 12),
          Text(
            text,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cover(OfflineDownloadTask task) {
    final theme = Theme.of(context);
    final placeholder = Container(
      width: 56,
      height: 72,
      color: theme.colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.menu_book_rounded,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
    if (task.coverUrl.isEmpty) {
      return placeholder;
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 56,
        height: 72,
        child: CachedImage(
          url: task.coverUrl,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _activeCard(BuildContext context, OfflineDownloadTask task) {
    final theme = Theme.of(context);
    final downloading = task.status == OfflineDownloadStatus.downloading;
    final statusText = switch (task.status) {
      OfflineDownloadStatus.downloading => context.localizations().downloadStatusRunning,
      OfflineDownloadStatus.paused => context.localizations().ttsPaused,
      OfflineDownloadStatus.failed => context.localizations().downloadStatusFailed,
      OfflineDownloadStatus.completed => '',
    };
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _cover(task),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${context.localizations().downloadProgress(task.completedChapters, task.totalChapters)}'
                        ' · $statusText',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (task.currentChapterTitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          context.localizations().downloadCurrent(task.currentChapterTitle ?? ''),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (task.status == OfflineDownloadStatus.failed) ...[
                        const SizedBox(height: 2),
                        Text(
                          context.localizations().downloadFailedHint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: task.progress,
                minHeight: 4,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    if (downloading) {
                      unawaited(_manager.pause(task.novelId));
                    } else {
                      unawaited(_manager.resume(task.novelId));
                    }
                  },
                  child: Text(downloading ? context.localizations().ttsPause : context.localizations().resume),
                ),
                TextButton(
                  onPressed: () => _confirmDelete(task),
                  child: Text(context.localizations().deleteLogs),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _completedCard(BuildContext context, OfflineDownloadTask task) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () => _openDownloaded(context, task.novelId),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cover(task),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.localizations().downloadProgress(task.completedChapters, task.totalChapters),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () =>
                              _openDownloaded(context, task.novelId),
                          child: Text(context.localizations().view),
                        ),
                        TextButton(
                          onPressed: () => _confirmDelete(task),
                          child: Text(context.localizations().deleteLogs),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDownloaded(BuildContext context, int novelId) {
    context.push(
      RoutePath.downloadedNovel,
      extra: {'novelId': novelId},
    );
  }

  Future<void> _confirmDelete(OfflineDownloadTask task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.localizations().downloadDelete),
        content: Text(context.localizations().downloadDeleteConfirm(task.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.localizations().cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.localizations().deleteLogs),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await _manager.deleteTask(task.novelId);
    }
  }
}
