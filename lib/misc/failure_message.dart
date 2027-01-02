import 'package:masiro/data/repository/model/failure.dart';
import 'package:masiro/l10n/app_localizations.dart';
import 'package:masiro/misc/zh_conversion.dart';

/// 把 [Failure] 渲染成当前语言的用户文案。
///
/// 所有面向用户的错误提示都必须经过这里，禁止把 `e.toString()` 直接展示。
extension FailureMessage on Failure {
  String localizedMessage(AppLocalizations localizations) {
    switch (type) {
      case FailureType.network:
        return localizations.errorNetwork;
      case FailureType.timeout:
        return localizations.errorTimeout;
      case FailureType.unauthorized:
        return localizations.errorUnauthorized;
      case FailureType.forbidden:
        return localizations.errorForbidden;
      case FailureType.cloudflareChallenge:
        return localizations.errorCloudflareChallenge;
      case FailureType.notFound:
        return localizations.errorNotFound;
      case FailureType.server:
        return _serverMessage(localizations);
      case FailureType.parse:
        return localizations.errorParse;
      case FailureType.unknown:
        return localizations.errorUnknown;
    }
  }

  /// 站点错误页写了说明（例如维护页的剩余时间）就只显示原文；
  /// 没有说明时用统一文案，503 以外附上状态码。
  String _serverMessage(AppLocalizations localizations) {
    final site = siteMessage;
    if (site != null) {
      if (localizations.localeName.startsWith('zh')) {
        return localizations.localeName.contains('Hant')
            ? ZhConversion.toTraditional(site)
            : site;
      }
      final minutes =
          RegExp(r'还剩\s*(\d+)\s*分钟').firstMatch(site)?.group(1);
      if (minutes != null) {
        return localizations.errorMaintenance(int.parse(minutes));
      }
    }
    final code = statusCode;
    return code == null || code == 503
        ? localizations.errorServer
        : localizations.errorWithStatus(code, localizations.errorServer);
  }
}
