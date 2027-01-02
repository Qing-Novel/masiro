import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/tts/core/reader_language_segments.dart';
import 'package:masiro/tts/providers/tts_synthesizers.dart';
import 'package:masiro/tts/tts_voice_check.dart';
import 'package:masiro/ui/widgets/tts_voice_missing_dialog.dart';

void main() {
  const english = SystemTtsVoiceOption(name: 'en', locale: 'en-US');
  const chinese = SystemTtsVoiceOption(name: 'zh', locale: 'zh-TW');
  const pending = SystemTtsVoiceOption(
    name: 'zh',
    locale: 'zh-CN',
    installed: false,
  );

  test('没有中文语音，或者还没下载，都算缺少', () {
    expect(
      missingVoiceLanguages(['你好'], voices: [english]),
      {ReaderSpeechLanguage.chinese},
    );
    expect(
      missingVoiceLanguages(['你好'], voices: [english, pending]),
      {ReaderSpeechLanguage.chinese},
    );
    expect(missingVoiceLanguages(['你好'], voices: [chinese]), isEmpty);
  });

  test('查不到语音列表时不提醒', () {
    expect(missingVoiceLanguages(['你好'], voices: const []), isEmpty);
  });

  test('夹杂的假名只在真的会用日文语音时才检查', () {
    expect(missingVoiceLanguages(['小名ペイス'], voices: [chinese]), isEmpty);
    expect(
      missingVoiceLanguages(
        ['小名ペイス'],
        voices: [chinese],
        voicePerScript: true,
      ),
      {ReaderSpeechLanguage.japanese},
    );
    expect(
      missingVoiceLanguages(
        ['小名ペイス'],
        voices: [chinese],
        voiceByLanguage: {'japanese': 'ja-voice'},
      ),
      {ReaderSpeechLanguage.japanese},
    );
  });

  testWidgets('提醒写明缺少的语言，可以仍然朗读', (tester) async {
    TtsVoiceMissingChoice? choice;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => choice = await showTtsVoiceMissingDialog(
              context,
              {ReaderSpeechLanguage.chinese},
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('voice data for Chinese'), findsOneWidget);
    await tester.tap(find.text('Read anyway'));
    await tester.pumpAndSettle();
    expect(choice, TtsVoiceMissingChoice.readAnyway);
  });
}
