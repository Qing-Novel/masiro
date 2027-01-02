import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:masiro/data/network/failure_mapper.dart';
import 'package:masiro/data/repository/model/failure.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/misc/failure_message.dart';
import 'package:masiro/ui/widgets/error_message.dart';

void main() {
  test('Future.timeout 的 TimeoutException 归类为 timeout', () {
    final failure = toFailure(TimeoutException('chapter request timeout'));
    expect(failure.type, FailureType.timeout);
  });

  group('服务器错误显示实际状态', () {
    final zh = lookupAppLocalizations(const Locale('zh'));
    final tw = lookupAppLocalizations(
      const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'TW',
      ),
    );
    final en = lookupAppLocalizations(const Locale('en'));
    const maintenancePage =
        '<h1 class="status-code">5 0 3</h1><h3 class="message-box">\n'
        '  真白白舔毛中，还剩 2 分钟就好啦\n</h3>';

    Failure respond(int status, Object? body) {
      final request = RequestOptions(path: '/');
      return toFailure(
        DioException.badResponse(
          statusCode: status,
          requestOptions: request,
          response: Response<Object?>(
            requestOptions: request,
            statusCode: status,
            data: body,
          ),
        ),
      );
    }

    test('维护页显示站点写的剩余时间', () {
      final failure = respond(503, maintenancePage);
      expect(failure.localizedMessage(zh), '真白白舔毛中，还剩 2 分钟就好啦');
      expect(
        failure.localizedMessage(tw),
        '真白白舔毛中，還剩 2 分鐘就好啦',
      );
      expect(
        failure.localizedMessage(en),
        'Mashiro is grooming her fur, just 2 more min to go',
      );
    });

    test('没有站点说明时用统一文案，503 以外附状态码', () {
      expect(
        respond(502, '').localizedMessage(zh),
        '服务器出错了，请稍后重试（HTTP 502）',
      );
      expect(respond(500, null).localizedMessage(zh), contains('HTTP 500'));
      expect(respond(503, '').localizedMessage(zh), zh.errorServer);
      expect(respond(404, '').localizedMessage(zh), zh.errorNotFound);
    });

    testWidgets('服务器错误页带图片，其它错误不带', (tester) async {
      Future<void> show(Failure failure) => tester.pumpWidget(
            MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: const Locale('zh'),
              home: ErrorMessage(failure: failure),
            ),
          );
      await show(respond(503, maintenancePage));
      expect(find.byType(Image), findsOneWidget);
      expect(find.textContaining('还剩 2 分钟'), findsOneWidget);
      await show(const Failure(FailureType.network));
      expect(find.byType(Image), findsNothing);
    });
  });
}
