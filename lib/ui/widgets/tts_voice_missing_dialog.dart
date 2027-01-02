import 'dart:io';

import 'package:flutter/material.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/tts/core/reader_language_segments.dart';
import 'package:masiro/tts/providers/tts_synthesizers.dart';

enum TtsVoiceMissingChoice { readAnyway, appSettings }

/// 提醒缺少语音包；关闭弹窗返回 null。
Future<TtsVoiceMissingChoice?> showTtsVoiceMissingDialog(
  BuildContext context,
  Set<ReaderSpeechLanguage> languages,
) {
  return showDialog<TtsVoiceMissingChoice>(
    context: context,
    builder: (_) => TtsVoiceMissingDialog(languages: languages),
  );
}

class TtsVoiceMissingDialog extends StatelessWidget {
  const TtsVoiceMissingDialog({super.key, required this.languages});

  final Set<ReaderSpeechLanguage> languages;

  @override
  Widget build(BuildContext context) {
    final l = context.localizations();
    final names = [
      for (final language in languages)
        switch (language) {
          ReaderSpeechLanguage.chinese => l.ttsLangChinese,
          ReaderSpeechLanguage.japanese => l.ttsLangJapanese,
          ReaderSpeechLanguage.korean => l.ttsLangKorean,
          ReaderSpeechLanguage.other => l.ttsLangOther,
        },
    ].join(', ');
    return AlertDialog(
      scrollable: true,
      icon: const Icon(Icons.record_voice_over_outlined),
      title: Text(l.ttsVoiceMissingTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.ttsVoiceMissingBody(names)),
          const SizedBox(height: 12),
          Text(l.ttsVoiceMissingHint),
        ],
      ),
      actions: [
        if (Platform.isAndroid || Platform.isWindows)
          TextButton(
            onPressed: SystemTtsBridge.openSystemSettings,
            child: Text(l.ttsVoiceMissingOpenSystem),
          ),
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(TtsVoiceMissingChoice.appSettings),
          child: Text(l.ttsVoiceMissingOpenApp),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(TtsVoiceMissingChoice.readAnyway),
          child: Text(l.ttsVoiceMissingContinue),
        ),
      ],
    );
  }
}
