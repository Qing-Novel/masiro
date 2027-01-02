import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/tts/providers/linux_speech.dart';

void main() {
  test('中文没选语音时用普通话，不落到英文', () {
    expect(linuxSpeechArguments('你好，ABC'), ['-v', 'cmn', '--', '你好，ABC']);
    expect(linuxSpeechArguments('12'), ['-v', 'cmn', '--', '12']);
  });

  test('以减号开头的正文不会被当成选项', () {
    final args = linuxSpeechArguments('-你好');
    expect(args.sublist(args.length - 2), ['--', '-你好']);
  });

  test('假名和汉字混排时分别用日文、中文语音', () {
    expect(linuxSpeechArguments('「小名<ペイー>佩'), [
      '-v',
      'cmn',
      '-m',
      '--',
      '<speak><voice xml:lang="cmn">「小名&lt;</voice>'
          '<voice xml:lang="ja">ペイー&gt;</voice>'
          '<voice xml:lang="cmn">佩</voice></speak>',
    ]);
  });

  test('用户选了语音就用选的', () {
    expect(
      linuxSpeechArguments('你好', voiceByLanguage: {'chinese': 'yue'}),
      ['-v', 'yue', '--', '你好'],
    );
  });

  test('普通话、粤语在设置里归到中文', () {
    expect(linuxVoiceLocale('cmn'), startsWith('zh'));
    expect(linuxVoiceLocale('cmn-latn-pinyin'), startsWith('zh'));
    expect(linuxVoiceLocale('yue'), startsWith('zh'));
    expect(linuxVoiceLocale('ja'), 'ja');
  });
}
