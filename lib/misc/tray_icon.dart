import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/misc/current_localizations.dart';
import 'package:masiro/tts/reader_tts_service.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

class MenuItemKey {
  static const String show = 'show_window';
  static const String hide = 'hide_window';
  static const String history = 'history';
  static const String favorites = 'favorites';
  static const String signIn = 'sign_in';
  static const String startTts = 'start_tts';
  static const String resumeTts = 'resume_tts';
  static const String pauseTts = 'pause_tts';
  static const String settings = 'settings';
  static const String exit = 'exit_app';
}

enum TrayTtsState { stopped, playing, paused }

bool _initialized = false;
bool _windowVisible = true;
TrayTtsState _ttsState = TrayTtsState.stopped;

Future<void> initSystemTray() async {
  await trayManager.setIcon(
    Platform.isWindows
        ? 'assets/icon/tray_icon.ico'
        : 'assets/icon/icon.png',
  );

  _initialized = true;
  ReaderTtsService.instance.addListener(_onTtsChanged);
  _ttsState = _currentTtsState;
  await updateTrayMenu(windowVisible: true);
}

TrayTtsState get _currentTtsState {
  final service = ReaderTtsService.instance;
  if (!service.isActive) {
    return TrayTtsState.stopped;
  }
  return service.isPaused ? TrayTtsState.paused : TrayTtsState.playing;
}

/// 朗读时每段都会通知，只在开始、暂停、停止切换时重建菜单。
void _onTtsChanged() {
  final state = _currentTtsState;
  if (state == _ttsState) {
    return;
  }
  _ttsState = state;
  unawaited(refreshTrayMenu());
}

/// 界面语言或播放状态变了，按当前状态重建菜单。
Future<void> refreshTrayMenu() => updateTrayMenu(windowVisible: _windowVisible);

/// 按窗口当前是否可见重建托盘菜单：可见时只显示「隐藏窗口」，
/// 隐藏时只显示「显示窗口」。
Future<void> updateTrayMenu({required bool windowVisible}) async {
  _windowVisible = windowVisible;
  if (!_initialized) {
    return;
  }
  await trayManager.setContextMenu(
    buildTrayMenu(
      currentLocalizations(),
      windowVisible: windowVisible,
      ttsState: _ttsState,
    ),
  );
}

@visibleForTesting
Menu buildTrayMenu(
  AppLocalizations localizations, {
  required bool windowVisible,
  required TrayTtsState ttsState,
}) {
  return Menu(
    items: [
      if (windowVisible)
        MenuItem(
          key: MenuItemKey.hide,
          label: localizations.hideWindow,
        )
      else
        MenuItem(
          key: MenuItemKey.show,
          label: localizations.showWindow,
        ),
      MenuItem.separator(),
      MenuItem(
        key: MenuItemKey.history,
        label: localizations.history,
      ),
      MenuItem(
        key: MenuItemKey.favorites,
        label: localizations.favorites,
      ),
      MenuItem(
        key: MenuItemKey.signIn,
        label: localizations.signIn,
      ),
      switch (ttsState) {
        TrayTtsState.stopped => MenuItem(
            key: MenuItemKey.startTts,
            label: localizations.trayStartTts,
          ),
        TrayTtsState.playing => MenuItem(
            key: MenuItemKey.pauseTts,
            label: localizations.trayPauseTts,
          ),
        TrayTtsState.paused => MenuItem(
            key: MenuItemKey.resumeTts,
            label: localizations.trayResumeTts,
          ),
      },
      MenuItem(
        key: MenuItemKey.settings,
        label: localizations.settings,
      ),
      MenuItem.separator(),
      MenuItem(
        key: MenuItemKey.exit,
        label: localizations.exit,
      ),
    ],
  );
}

/// 窗口藏在托盘时先显示出来；已经可见就不动它。
Future<void> ensureDesktopWindowVisible() async {
  if (!await windowManager.isVisible() || await windowManager.isMinimized()) {
    await showDesktopWindow();
  }
}

/// 恢复窗口并同步托盘菜单；托盘菜单和桌面通知共用。
///
/// Linux(GTK) 下窗口被 hide 后再 show，Flutter 视图不会自动重绘，
/// 会一直黑屏；这里先恢复最小化状态，再微调一次窗口尺寸并强制排一帧，
/// 促使引擎重新渲染。
Future<void> showDesktopWindow() async {
  if (await windowManager.isMinimized()) {
    await windowManager.restore();
  }
  await windowManager.show();
  await windowManager.focus();

  if (Platform.isLinux) {
    // show() 返回时 GTK 窗口可能尚未完成 map，此时调整尺寸不会触发重绘，
    // 表现为需要点两次才能显示；等待窗口 map 完成后再调整。
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final size = await windowManager.getSize();
    await windowManager.setSize(Size(size.width + 1, size.height));
    await windowManager.setSize(size);
  }
  WidgetsBinding.instance.scheduleForcedFrame();
  await updateTrayMenu(windowVisible: true);
}
