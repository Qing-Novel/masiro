import 'package:masiro/tts/core/reader_language_segments.dart';

/// espeak 的语音表里，中文写作 cmn（普通话）、yue（粤语），不是 zh。
String linuxVoiceLocale(String language) {
  final code = language.toLowerCase();
  if (code == 'cmn' || code.startsWith('cmn-')) {
    return 'zh-CN';
  }
  if (code == 'yue' || code.startsWith('yue-')) {
    return 'zh-HK';
  }
  return language;
}

/// 拼出 espeak 的语音与正文参数。
///
/// 不指定语音时 espeak 用英文，会把每个汉字念成「Chinese letter」；
/// 日文语音念汉字、中文语音念假名也一样，所以按文字种类分别指定语音。
List<String> linuxSpeechArguments(
  String text, {
  Map<String, String> voiceByLanguage = const {},
  String chineseVoice = 'cmn',
}) {
  String voiceFor(ReaderSpeechLanguage language) {
    final selected = voiceByLanguage[language.name]?.trim() ?? '';
    if (selected.isNotEmpty) {
      return selected;
    }
    return switch (language) {
      ReaderSpeechLanguage.japanese => 'ja',
      ReaderSpeechLanguage.korean => 'ko',
      _ => chineseVoice,
    };
  }

  final runs = <({ReaderSpeechLanguage language, StringBuffer text})>[];
  final pending = StringBuffer();
  for (final rune in text.runes) {
    final char = String.fromCharCode(rune);
    final language = speechScriptOf(rune);
    if (language == null) {
      // 标点、数字和字母跟着前面的文字念。
      (runs.isEmpty ? pending : runs.last.text).write(char);
    } else if (runs.isNotEmpty && runs.last.language == language) {
      runs.last.text.write(char);
    } else {
      runs.add((language: language, text: StringBuffer('$pending$char')));
      pending.clear();
    }
  }

  // 正文可能以「-」开头，用「--」隔开，免得被当成选项。
  if (runs.length <= 1) {
    final language =
        runs.isEmpty ? ReaderSpeechLanguage.chinese : runs.single.language;
    return ['-v', voiceFor(language), '--', text];
  }
  final markup = StringBuffer('<speak>');
  for (final run in runs) {
    markup
      ..write('<voice xml:lang="${_escape(voiceFor(run.language))}">')
      ..write(_escape(run.text.toString()))
      ..write('</voice>');
  }
  markup.write('</speak>');
  return ['-v', voiceFor(runs.first.language), '-m', '--', '$markup'];
}

/// 汉字、假名、谚文对应的语言；标点、数字和字母返回 null。
ReaderSpeechLanguage? speechScriptOf(int rune) {
  bool within(int start, int end) => rune >= start && rune <= end;
  if (within(0x4e00, 0x9fff) ||
      within(0x3400, 0x4dbf) ||
      within(0xf900, 0xfaff) ||
      within(0x20000, 0x323af) ||
      rune == 0x3005) {
    return ReaderSpeechLanguage.chinese;
  }
  if (within(0x3041, 0x3096) ||
      within(0x30a1, 0x30fa) ||
      within(0x30fc, 0x30fe) ||
      within(0x31f0, 0x31ff) ||
      within(0xff66, 0xff9f)) {
    return ReaderSpeechLanguage.japanese;
  }
  if (within(0xac00, 0xd7af) ||
      within(0x1100, 0x11ff) ||
      within(0x3130, 0x318f)) {
    return ReaderSpeechLanguage.korean;
  }
  return null;
}

String _escape(String value) => value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
