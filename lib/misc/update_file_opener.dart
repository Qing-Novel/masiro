import 'dart:io';

import 'package:flutter/services.dart';
import 'package:masiro/misc/current_localizations.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/update_package_cleanup.dart';

const _filesChannel = MethodChannel('com.qingnovel.masiro/files');

/// Android 直接交给系统 PackageInstaller，不经过通用文件选择器。
Future<void> installOrOpenUpdateFile(String path) async {
  await UpdatePackageCleanup.markOpened(path);
  if (isAndroid) {
    final installed = await _filesChannel.invokeMethod<bool>(
      'installApk',
      {'path': path},
    );
    if (installed != true) {
      throw FileSystemException(currentLocalizations().updateInstallRejected);
    }
    return;
  }
  await openUpdateFile(path);
}

/// 其他平台只调用系统的“打开文件”动作，由用户选择已安装的软件。
Future<void> openUpdateFile(String path) async {
  if (isIOS || isOhos) {
    final opened = await _filesChannel.invokeMethod<bool>(
      'openFile',
      {'path': path},
    );
    if (opened != true) {
      throw FileSystemException(currentLocalizations().updateNoApp);
    }
    return;
  }

  if (Platform.isWindows) {
    await Process.start(
      'cmd',
      ['/c', 'start', '', path],
      runInShell: true,
    );
    return;
  }
  if (Platform.isMacOS) {
    await Process.start('open', [path]);
    return;
  }
  if (Platform.isLinux) {
    await Process.start('xdg-open', [path]);
    return;
  }
  throw FileSystemException(currentLocalizations().updateOpenUnsupported);
}
