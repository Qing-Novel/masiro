import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/data/repository/model/notice_center.dart';
import 'package:masiro/data/repository/notice_notification_service.dart';
import 'package:masiro/data/repository/notice_push_engine.dart';
import 'package:masiro/data/repository/notice_push_store.dart';
import 'package:masiro/l10n/app_localizations_zh.dart';

void main() {
  NoticePushEvent event(NoticeTab tab, String id) => NoticePushEvent(
        tab: tab,
        itemId: id,
        title: '标题',
        content: '内容$id',
        targetUrl: '',
        novelId: 1,
        chapterId: 1,
        noticeId: '1',
        userName: '小明',
      );

  ({String title, String body}) textOf(NoticeTab tab) =>
      NoticeNotificationService.instance.notificationText(
        NoticePushBatch(
          accountId: 1,
          accountName: '账号',
          tab: tab,
          events: [event(tab, 'a'), event(tab, 'b')],
        ),
        const NoticePushSettings(),
        AppLocalizationsZh(),
      );

  test('多条通知的标题是「类型（数量）」', () {
    expect(textOf(NoticeTab.novelUpdate).title, '小说更新（2 条）');
  });

  test('回复通知写明谁回复了什么', () {
    expect(textOf(NoticeTab.reply).body, '小明 回复了你：内容a');
  });
}
