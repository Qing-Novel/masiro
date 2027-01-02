import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/l10n/app_localizations_zh.dart';
import 'package:masiro/misc/tray_icon.dart';

void main() {
  test('托盘的朗读项跟着状态变：开始、暂停、继续', () {
    String? labelOf(TrayTtsState state) {
      final menu = buildTrayMenu(
        AppLocalizationsZh(),
        windowVisible: true,
        ttsState: state,
      );
      final items = [
        MenuItemKey.startTts,
        MenuItemKey.pauseTts,
        MenuItemKey.resumeTts,
      ].map(menu.getMenuItem).nonNulls;
      return items.single.label;
    }

    expect(labelOf(TrayTtsState.stopped), '开始朗读');
    expect(labelOf(TrayTtsState.playing), '暂停播放');
    expect(labelOf(TrayTtsState.paused), '继续播放');
  });

  testWidgets('恢复窗口后托盘菜单改为「隐藏窗口」', (tester) async {
    final windowCalls = <String>[];
    final menus = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        windowCalls.add(call.method);
        return switch (call.method) {
          'isMinimized' => false,
          'getBounds' => {'x': 0.0, 'y': 0.0, 'width': 800.0, 'height': 600.0},
          _ => true,
        };
      },
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('tray_manager'),
      (call) async {
        if (call.method == 'setContextMenu') {
          menus.add('${call.arguments}');
        }
        return true;
      },
    );

    await tester.runAsync(() async {
      await initSystemTray();
      await updateTrayMenu(windowVisible: false);
      expect(menus.last, contains(MenuItemKey.show));
      await showDesktopWindow();
    });

    expect(windowCalls, containsAllInOrder(['show', 'focus']));
    expect(menus.last, contains(MenuItemKey.hide));
    expect(menus.last, isNot(contains(MenuItemKey.show)));
  });
}
