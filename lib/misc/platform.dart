import 'dart:io';

import 'package:masiro/misc/update_build_variant.dart';

/// HarmonyOS NEXT：OHOS Flutter 的 dart:io 把系统名报成 `ohos`。
/// 用来在选择本地存储实现、跳过 Isar 等场景做分支。
bool get isOhos => Platform.operatingSystem == 'ohos';

bool get isAndroid => Platform.isAndroid;
bool get isIOS => Platform.isIOS;

bool isDesktop = Platform.isMacOS || Platform.isLinux || Platform.isWindows;

/// 桌面端 Windows/Linux 使用 CEF，macOS 使用 WKWebView。
/// no-webview 构建没有内置浏览器内核，不能打开应用内网页。
bool get supportsDesktopCefWebView =>
    (Platform.isWindows || Platform.isLinux) && !updateNoWebViewBuild;

bool get supportsInAppWebView {
  if (Platform.isWindows || Platform.isLinux) {
    return !updateNoWebViewBuild;
  }
  if (Platform.isMacOS) {
    return !updateNoWebViewBuild;
  }
  return true;
}

/// 鸿蒙按手机处理：需要底部导航、移动端登录页与移动端交互。
bool isMobilePhone = Platform.isAndroid || Platform.isIOS || isOhos;
