import 'dart:io';

import 'package:masiro/misc/platform.dart';
import 'package:masiro/tts/core/reader_language_segments.dart';
import 'package:masiro/tts/providers/linux_speech.dart';
import 'package:masiro/tts/providers/tts_synthesizers.dart';
import 'package:masiro/tts/tts_log.dart';

/// 朗读 [texts] 要用、但系统没有安装语音的语言；查不到语音列表时当作不缺。
///
/// Linux 按文字种类分别选语音，其他平台没有单独选语音的语言都用中文语音。
Set<ReaderSpeechLanguage> missingVoiceLanguages(
  Iterable<String> texts, {
  required List<SystemTtsVoiceOption> voices,
  Map<String, String> voiceByLanguage = const {},
  bool voicePerScript = false,
}) {
  final installed = voices.where((voice) => voice.installed).toList();
  if (voices.isEmpty) {
    return const {};
  }
  final needed = <ReaderSpeechLanguage>{};
  for (final text in texts) {
    for (final rune in text.runes) {
      final language = speechScriptOf(rune);
      if (language == null) {
        continue;
      }
      final selected = voiceByLanguage[language.name]?.trim() ?? '';
      needed.add(
        voicePerScript || selected.isNotEmpty
            ? language
            : ReaderSpeechLanguage.chinese,
      );
    }
  }
  return {
    for (final language in needed)
      if (!installed.any((voice) => _speaks(voice, language))) language,
  };
}

bool _speaks(SystemTtsVoiceOption voice, ReaderSpeechLanguage language) {
  final code = voice.locale.toLowerCase().split(RegExp('[-_]')).first;
  return switch (language) {
    ReaderSpeechLanguage.chinese =>
      const {'zh', 'zho', 'chi', 'cmn', 'yue'}.contains(code),
    ReaderSpeechLanguage.japanese => const {'ja', 'jpn'}.contains(code),
    ReaderSpeechLanguage.korean => const {'ko', 'kor'}.contains(code),
    ReaderSpeechLanguage.other => true,
  };
}

/// 读取系统语音列表并检查；太慢或出错时不拦住朗读。
Future<Set<ReaderSpeechLanguage>> findMissingSystemVoices(
  Iterable<String> texts,
  Map<String, String> voiceByLanguage,
) async {
  // 鸿蒙的语音列表不完整，无法据此判断。
  if (isOhos) {
    return const {};
  }
  try {
    final voices =
        await SystemTtsBridge.voices().timeout(const Duration(seconds: 4));
    return missingVoiceLanguages(
      texts,
      voices: voices,
      voiceByLanguage: voiceByLanguage,
      voicePerScript: Platform.isLinux,
    );
  } catch (error) {
    TtsLog.e('voice check failed', error: error);
    return const {};
  }
}
