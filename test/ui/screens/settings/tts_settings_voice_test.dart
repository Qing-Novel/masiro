import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/misc/system_library.dart';
import 'package:masiro/tts/tts_settings_store.dart';
import 'package:masiro/ui/screens/settings/tts_settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    '系统语音选回「自动」后仍显示「自动」',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({});
      await const TtsSettingsStore().save(
        const TtsSettings(
          source: 'system',
          systemVoiceByLanguage: {'chinese': 'yue'},
        ),
      );
      // 语音列表来自真的 espeak 进程，要在真实时间里等它结束。
      await tester.runAsync(() async {
        await tester.pumpWidget(
          const MaterialApp(
            locale: Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: TtsSettingsScreen(),
          ),
        );
        for (var i = 0; i < 30; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 100));
          await tester.pump();
          if (find.text('yue (zh-HK)').evaluate().isNotEmpty) {
            break;
          }
        }
      });
      final field = find.ancestor(
        of: find.text('yue (zh-HK)'),
        matching: find.byType(DropdownButtonFormField<String>),
      );
      expect(field, findsOneWidget);
      final others = find.text('自动').evaluate().length;

      await tester.tap(field);
      await tester.pumpAndSettle();
      await tester.tap(find.text('自动').last);
      await tester.pumpAndSettle();

      expect(find.text('yue (zh-HK)'), findsNothing);
      expect(find.text('自动').evaluate().length, others + 1);
      await tester.pump(const Duration(seconds: 2));
    },
    skip: !Platform.isLinux || SystemLibraries.isMissing(SystemLibrary.espeak),
  );
}
