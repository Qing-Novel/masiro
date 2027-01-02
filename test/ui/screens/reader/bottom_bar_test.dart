import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/ui/screens/reader/bottom_bar.dart';

void main() {
  testWidgets('进度条和章节名不铺底色，点空白处也不会点到正文', (tester) async {
    var pageTaps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => pageTaps++,
                ),
              ),
              BottomBar(
                isVisible: true,
                backgroundColor: Colors.amber,
                chapterTitle: '第一章',
                pageIndex: 0,
                pageCount: 4,
                showProgress: true,
                onNavigateTo: (_) {},
                onSettingsClicked: () {},
                onCommentClicked: () {},
                onSeek: (_) {},
                onChapterListClicked: () {},
              ),
            ],
          ),
        ),
      ),
    );

    final painted = find.byWidgetPredicate(
      (w) => w is Material && w.color == Colors.amber,
    );
    expect(painted, findsOneWidget);
    expect(
      tester.getRect(painted).top,
      greaterThanOrEqualTo(tester.getRect(find.text('第一章')).bottom),
    );
    expect(
      find.descendant(of: painted, matching: find.byIcon(Icons.settings_rounded)),
      findsOneWidget,
    );

    await tester.tapAt(tester.getCenter(find.text('第一章')));
    expect(pageTaps, 0);
    await tester.tapAt(const Offset(400, 100));
    expect(pageTaps, 1);
  });
}
