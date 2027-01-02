import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/ui/screens/about/usage_guide_screen.dart';

void main() {
  test('各语言的使用说明与原文条目一一对应', () {
    final source = usageGuideSections(const Locale('zh'));
    final others = [
      usageGuideSections(const Locale('en')),
      usageGuideSections(
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
          countryCode: 'TW',
        ),
      ),
    ];
    for (final guide in others) {
      expect(guide, isNot(same(source)));
      expect(
        [for (final (_, bullets) in guide) bullets.length],
        [for (final (_, bullets) in source) bullets.length],
      );
      expect(guide.first.$1, isNot(source.first.$1));
    }
  });
}
