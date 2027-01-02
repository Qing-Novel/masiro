import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/data/repository/model/chapter_detail.dart';
import 'package:masiro/data/repository/model/volume.dart';
import 'package:masiro/tts/core/reader_tts_core.dart';
import 'package:masiro/tts/tts_content.dart';

void main() {
  List<TtsSegment> segmentsOf(String text) {
    return adaptReaderBlocksToTts([
      TtsReaderBlock(text: text, blockIndex: 0),
    ]);
  }

  test('句末闭合引号留在当前段，避免高亮漏标点', () {
    final segments = segmentsOf('真的会让人有些心累噗噗嗤！」');

    expect(segments, hasLength(1));
    expect(segments.single.text, '真的会让人有些心累噗噗嗤！」');
    expect(segments.single.endOffset, '真的会让人有些心累噗噗嗤！」'.length);
  });

  test('句末闭合方括号留在当前段', () {
    final segments = segmentsOf('用的那对翅膀。］');

    expect(segments, hasLength(1));
    expect(segments.single.text, '用的那对翅膀。］');
  });

  test('下一句开头的引号不会被上一句吞掉', () {
    final segments = segmentsOf('第一句！「第二句」');

    expect(segments.map((segment) => segment.text).toList(), [
      '第一句！',
      '「第二句」',
    ]);
  });

  test('连续句末符号后的闭合标点一次吸收', () {
    final segments = segmentsOf('真的吗……？！」');

    expect(segments, hasLength(1));
    expect(segments.single.text, '真的吗……？！」');
  });

  test('只有不换行空格、零宽空格或间隔点的段落不朗读', () {
    for (final blank in ['\u00a0', '\u00a0 \u00a0', '\ufeff', '···']) {
      expect(segmentsOf(blank), isEmpty, reason: blank.codeUnits.toString());
    }
  });

  test('段首的不换行空格不朗读，位置仍对应原文', () {
    final segment = segmentsOf('\u00a0 \u00a0 只是').single;

    expect(segment.text, '只是');
    expect(segment.startOffset, 4);
    expect(segment.endOffset, 6);
  });

  group('卷名', () {
    Chapter chapter(int id) => Chapter(
          id: id,
          novelId: 1,
          volumeId: 1,
          title: '第$id话',
          limitLv: 0,
          cost: 0,
          createdTime: DateTime(2026),
          updatedTime: DateTime(2026),
        );
    List<TtsSegment> segmentsFor(int chapterId) => ttsSegmentsForChapter(
          ChapterDetail(
            chapterId: chapterId,
            title: '第$chapterId话',
            textContent: '第一卷正文。',
            content: ChapterContent(
              elements: [
                HeadingContent(level: 1, text: '第一卷'),
                TextContent(text: '正文。'),
              ],
            ),
            volumes: [
              Volume(id: 1, title: '第一卷', chapters: [chapter(1), chapter(2)]),
            ],
            csrfToken: '',
            paymentInfo: null,
          ),
        );

    test('每卷第一章朗读卷名', () {
      expect(segmentsFor(1).map((s) => s.text), ['第一卷', '正文。']);
    });

    test('其余章节页面上没有卷名，也不朗读，位置索引不变', () {
      final segments = segmentsFor(2);
      expect(segments.map((s) => s.text), ['正文。']);
      expect(segments.single.blockIndex, 1);
    });
  });
}
