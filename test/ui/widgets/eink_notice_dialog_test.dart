import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/ui/widgets/eink_notice_dialog.dart';

void main() {
  testWidgets('电子书自动开启无动画模式时说明原因，并可前往设置', (tester) async {
    bool? openSettings;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                openSettings = await showEinkNoticeDialog(context),
            child: const Text('open'),
          ),
        ),
      ),
    );
    for (final (button, expected) in [('知道了', false), ('前往无动画设置', true)]) {
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.textContaining('已自动开启「无动画模式」'), findsOneWidget);
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
      expect(openSettings, expected);
    }
  });
}
