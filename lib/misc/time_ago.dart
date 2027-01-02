import 'package:masiro/misc/current_localizations.dart';

/// 把 `2026-12-02 08:23:19` 这样的时间转成「8分钟前」这样的相对时间。
String timeAgo(String raw, {DateTime? now}) {
  final parsed = DateTime.tryParse(raw.replaceFirst(' ', 'T'));
  if (parsed == null) {
    return raw;
  }
  final current = now ?? DateTime.now();
  final diff = current.difference(parsed);
  if (diff.isNegative) {
    return currentLocalizations().timeJustNow;
  }
  if (diff.inMinutes < 1) {
    return currentLocalizations().timeJustNow;
  }
  if (diff.inMinutes < 60) {
    return currentLocalizations().timeMinutesAgo(diff.inMinutes);
  }
  if (diff.inHours < 24) {
    return currentLocalizations().timeHoursAgo(diff.inHours);
  }
  if (diff.inDays == 1) {
    return currentLocalizations().timeYesterday;
  }
  if (diff.inDays < 30) {
    return currentLocalizations().timeDaysAgo(diff.inDays);
  }
  if (diff.inDays < 365) {
    return currentLocalizations().timeMonthsAgo(diff.inDays ~/ 30);
  }
  return currentLocalizations().timeYearsAgo(diff.inDays ~/ 365);
}
