import 'dart:ui';

import 'package:flutter/widgets.dart' show basicLocaleListResolution;
import 'package:masiro/bloc/global/app_locale_cubit.dart';
import 'package:masiro/data/repository/preferences_repository.dart';
import 'package:masiro/l10n/app_localizations.dart';

/// 没有 BuildContext 的地方（托盘、系统通知、朗读服务）取界面文案。
///
/// 先看应用内选的语言，跟随系统时按系统语言匹配。
AppLocalizations currentLocalizations() {
  Locale? locale;
  try {
    locale = AppLanguage.fromCode(PreferencesRepository().language).locale;
  } catch (_) {
    // 偏好设置还没初始化时按跟随系统处理。
  }
  return lookupAppLocalizations(
    locale ??
        basicLocaleListResolution(
          PlatformDispatcher.instance.locales,
          AppLocalizations.supportedLocales,
        ),
  );
}
