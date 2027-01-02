import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:masiro/data/repository/history_repository.dart';
import 'package:masiro/data/repository/user_repository.dart';
import 'package:masiro/di/get_it.dart';
import 'package:masiro/misc/constant.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/share.dart';
import 'package:masiro/misc/toast.dart';
import 'package:masiro/misc/web_cover_cache.dart';
import 'package:masiro/misc/web_cover_script.dart';
import 'package:masiro/ui/screens/login/login_browser.dart';
import 'package:masiro/ui/widgets/loading_indicator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_cef/webview_cef.dart' as cef;

/// Windows/Linux 桌面端通用 CEF 页面，用于“链接用应用内打开”。
class DesktopWebViewScreen extends StatefulWidget {
  const DesktopWebViewScreen({
    super.key,
    required this.url,
    this.title,
    this.scriptAfterLoad,
    this.popAfterScript = false,
    this.recordHistory = true,
    this.javascriptChannelName,
  });

  final String url;
  final String? title;
  final String? scriptAfterLoad;
  final bool popAfterScript;
  final bool recordHistory;
  final String? javascriptChannelName;

  @override
  State<DesktopWebViewScreen> createState() => _DesktopWebViewScreenState();
}

class _DesktopWebViewScreenState extends State<DesktopWebViewScreen> {
  cef.WebViewController? _controller;
  String _currentUrl = '';
  String _title = '';
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.url;
    _title = widget.title ?? '';
    unawaited(_initialize());
  }

  Future<void> _initialize() async {
    try {
      await ensureCefInitialized();
      final controller = cef.WebviewManager().createWebView(
        loading: const Center(child: AppLoadingIndicator()),
      );
      final channelName = widget.javascriptChannelName;
      if (channelName != null && channelName.isNotEmpty) {
        await controller.setJavaScriptChannels({
          cef.JavascriptChannel(
            name: channelName,
            onMessageReceived: (message) {
              getIt<Logger>().i('webview-js: ${message.message}');
            },
          ),
        });
      }
      controller.setWebviewListener(
        cef.WebviewEventsListener(
          onTitleChanged: (title) {
            if (mounted && title.isNotEmpty) setState(() => _title = title);
          },
          onUrlChanged: (url) {
            if (mounted && url.isNotEmpty) setState(() => _currentUrl = url);
          },
          onLoadEnd: (controller, url) {
            if (!mounted) return;
            setState(() => _loading = false);
            unawaited(_recordHistory(url.isEmpty ? _currentUrl : url));
            unawaited(_runScript());
          },
          onLoadStart: (controller, url) {
            if (mounted) setState(() => _loading = true);
          },
        ),
      );
      _controller = controller;
      await controller.initialize(widget.url);
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _loading = false;
      });
    } catch (error, stackTrace) {
      getIt<Logger>().e('desktop webview failed', error: error, stackTrace: stackTrace);
      if (mounted) {
        setState(() {
          _loading = false;
          _error = '$error';
        });
      }
    }
  }

  Future<void> _runScript() async {
    final script = widget.scriptAfterLoad;
    if (script == null || script.isEmpty) return;
    try {
      await _controller?.evaluateJavascript(script);
      if (widget.popAfterScript) {
        await Future<void>.delayed(const Duration(milliseconds: 800));
        if (mounted) context.pop();
      }
    } catch (error) {
      getIt<Logger>().w('desktop webview script failed: $error');
    }
  }

  Future<void> _recordHistory(String url) async {
    if (!widget.recordHistory) return;
    final uri = Uri.tryParse(url);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty ||
        uri.path.startsWith('/admin/auth/')) {
      return;
    }
    try {
      final user = await getIt<UserRepository>().getCurrentUser();
      final fallback = widget.title?.trim() ?? '';
      final title = _title.trim().isNotEmpty
          ? _title.trim()
          : (fallback.isNotEmpty ? fallback : url);
      final images = <String>[];
      try {
        final raw = await _controller?.evaluateJavascript(webCoverScript);
        images.addAll(_decodeJsList(raw));
        if (images.isEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 450));
          final retry =
              await _controller?.evaluateJavascript(webCoverScript);
          images.addAll(_decodeJsList(retry));
        }
      } catch (_) {}
      String image = '';
      var localCover = '';
      for (final candidate in images) {
        final resolved = uri.resolve(candidate).toString();
        localCover = await cacheWebCover(resolved, referer: url);
        getIt<Logger>().i(
          'desktop webview cover candidate=$resolved local=$localCover',
        );
        if (localCover.isNotEmpty) {
          image = resolved;
          break;
        }
        if (image.isEmpty) image = resolved;
      }
      await HistoryRepository().recordWebOpen(
        userId: user?.userId ?? defaultUserId,
        url: url,
        title: title,
        coverUrl: localCover.isNotEmpty ? localCover : image,
      );
    } catch (error) {
      getIt<Logger>().w('desktop webview history failed: $error');
    }
  }

  List<String> _decodeJsList(dynamic result) {
    if (result is List) {
      return result.whereType<String>().toList();
    }
    if (result is! String) return const <String>[];
    try {
      final decoded = jsonDecode(result);
      if (decoded is List) {
        return decoded.whereType<String>().toList();
      }
    } catch (_) {}
    final single = _decodeJsString(result);
    return single.isEmpty ? const <String>[] : <String>[single];
  }

  String _decodeJsString(dynamic result) {
    if (result is! String) return '';
    final text = result.trim();
    if (text.length >= 2 && text.startsWith('"') && text.endsWith('"')) {
      try {
        final decoded = jsonDecode(text);
        if (decoded is String) return decoded.trim();
      } catch (_) {
        return text;
      }
    }
    return text;
  }

  Future<void> _share() async {
    final text = _title.isEmpty ? _currentUrl : '$_title $_currentUrl';
    final shared = await trySystemShare(text);
    if (shared || !mounted) return;
    await Clipboard.setData(ClipboardData(text: _currentUrl));
    if (mounted) context.localizations().copied.toast();
  }

  @override
  void dispose() {
    unawaited(_controller?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(_title.isEmpty ? (widget.title ?? '') : _title),
        actions: [
          IconButton(
            tooltip: context.localizations().webBack,
            onPressed: () => unawaited(controller?.goBack()),
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          IconButton(
            tooltip: context.localizations().webForward,
            onPressed: () => unawaited(controller?.goForward()),
            icon: const Icon(Icons.arrow_forward_ios_rounded),
          ),
          IconButton(
            tooltip: context.localizations().refresh,
            onPressed: () => unawaited(controller?.reload()),
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            tooltip: context.localizations().share,
            onPressed: _share,
            icon: const Icon(Icons.share_rounded),
          ),
          IconButton(
            tooltip: context.localizations().webOpenInBrowser,
            onPressed: () => launchUrl(
              Uri.parse(_currentUrl),
              mode: LaunchMode.externalApplication,
            ),
            icon: const Icon(Icons.open_in_browser_rounded),
          ),
        ],
      ),
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SelectableText(_error!),
              ),
            )
          : controller == null
              ? const Center(child: AppLoadingIndicator())
              : Stack(
                  children: [
                    ValueListenableBuilder<bool>(
                      valueListenable: controller,
                      builder: (context, ready, _) => ready
                          ? controller.webviewWidget
                          : const Center(child: AppLoadingIndicator()),
                    ),
                    if (_loading)
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                  ],
                ),
    );
  }
}
