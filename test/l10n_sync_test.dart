import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/l10n/app_localizations_en.dart';
import 'package:masiro/l10n/app_localizations_zh.dart';
import 'package:masiro/misc/home_quick_menu.dart';

void main() {
  test('每条文案在各语言里都有', () {
    Set<String> keys(String name) => (jsonDecode(
          File('lib/l10n/$name.arb').readAsStringSync(),
        ) as Map<String, dynamic>)
            .keys
            .where((key) => !key.startsWith('@'))
            .toSet();
    final source = keys('app_zh');
    for (final name in ['app_en', 'app_zh_hant_tw', 'app_zh_hant_hk']) {
      expect(source.difference(keys(name)), isEmpty, reason: name);
    }
  });

  test('每个快捷入口都有名称', () {
    for (final l in [AppLocalizationsZh(), AppLocalizationsEn()]) {
      for (final action in homeQuickMenuActions) {
        expect(siteFeatureLabel(l, action.id), isNot(action.id));
      }
    }
  });
}
