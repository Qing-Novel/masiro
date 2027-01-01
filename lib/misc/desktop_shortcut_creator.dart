import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

/// 桌面端快捷方式。Android/HarmonyOS 仍走原生 ShortcutManager/Service。
Future<bool> createDesktopShortcut({
  required String shortcutId,
  required String label,
  required String route,
  required String iconPath,
}) async {
  try {
    if (Platform.isWindows) {
      return _createWindowsShortcut(shortcutId, label, route, iconPath);
    }
    if (Platform.isLinux) {
      return _createLinuxShortcut(shortcutId, label, route, iconPath);
    }
    if (Platform.isMacOS) {
      return _createMacShortcut(shortcutId, label, route, iconPath);
    }
    return false;
  } catch (_) {
    return false;
  }
}

String _safeName(String label, String fallback) {
  final value = label
      .replaceAll(RegExp(r'[\\/:*?"<>|\r\n\t]'), '_')
      .trim()
      .replaceAll(RegExp(r'[. ]+$'), '');
  return value.isEmpty ? fallback : value;
}

Future<String?> _desktopDirectory() async {
  if (Platform.isWindows) {
    try {
      final result = await Process.run(
        'powershell',
        const [
          '-NoProfile',
          '-Command',
          "[Environment]::GetFolderPath('Desktop')",
        ],
      );
      final path = (result.stdout as String).trim();
      if (path.isNotEmpty && Directory(path).existsSync()) return path;
    } catch (_) {}
    final home = Platform.environment['USERPROFILE'];
    if (home != null) {
      for (final name in const ['Desktop', r'OneDrive\Desktop']) {
        final path = p.join(home, name);
        if (Directory(path).existsSync()) return path;
      }
    }
    return null;
  }
  if (Platform.isLinux) {
    try {
      final result = await Process.run('xdg-user-dir', const ['DESKTOP']);
      final path = (result.stdout as String).trim();
      if (path.isNotEmpty && Directory(path).existsSync()) return path;
    } catch (_) {}
    final home = Platform.environment['HOME'];
    if (home != null) {
      final path = p.join(home, 'Desktop');
      if (Directory(path).existsSync()) return path;
    }
    return null;
  }
  if (Platform.isMacOS) {
    final home = Platform.environment['HOME'];
    if (home != null) {
      final path = p.join(home, 'Desktop');
      if (Directory(path).existsSync()) return path;
    }
  }
  return null;
}

Future<bool> _createWindowsShortcut(
  String shortcutId,
  String label,
  String route,
  String iconPath,
) async {
  final desktop = await _desktopDirectory();
  if (desktop == null) return false;
  final ico = await _writeIcoFile(shortcutId, iconPath);
  final file = File(p.join(desktop, '${_safeName(label, 'Masiro')}.lnk'));
  final executable = Platform.resolvedExecutable;
  final icon = ico == null ? '' : '${ico.path},0';
  String q(String value) => "'${value.replaceAll("'", "''")}'";
  final script = '''
\$ws = New-Object -ComObject WScript.Shell
\$s = \$ws.CreateShortcut(${q(file.path)})
\$s.TargetPath = ${q(executable)}
\$s.Arguments = ${q(route)}
\$s.WorkingDirectory = ${q(File(executable).parent.path)}
\$s.IconLocation = ${q(icon)}
\$s.Save()
''';
  final result = await Process.run(
    'powershell',
    const ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-Command', script],
  );
  if (result.exitCode != 0) return false;
  return file.existsSync();
}

Future<File?> _writeIcoFile(String shortcutId, String pngPath) async {
  try {
    final source = File(pngPath);
    if (!await source.exists()) return null;
    final decoded = img.decodeImage(await source.readAsBytes());
    if (decoded == null) return null;
    final square = img.copyResizeCropSquare(decoded, size: 256);
    final png = Uint8List.fromList(img.encodePng(square));
    final header = BytesBuilder()
      ..add(<int>[0, 0, 1, 0, 1, 0])
      ..add(<int>[0, 0, 0, 0, 1, 0, 32, 0])
      ..add(<int>[
        png.length & 0xff,
        (png.length >> 8) & 0xff,
        (png.length >> 16) & 0xff,
        (png.length >> 24) & 0xff,
        22, 0, 0, 0,
      ])
      ..add(png);
    final dir = Directory(p.join(File(pngPath).parent.path, 'shortcut_icons'));
    if (!await dir.exists()) await dir.create(recursive: true);
    final file = File(p.join(dir.path, '$shortcutId.ico'));
    await file.writeAsBytes(header.takeBytes(), flush: true);
    return file;
  } catch (_) {
    return null;
  }
}

Future<bool> _createLinuxShortcut(
  String shortcutId,
  String label,
  String route,
  String iconPath,
) async {
  final desktop = await _desktopDirectory();
  if (desktop == null) return false;
  final file = File(p.join(desktop, '${_safeName(label, 'Masiro')}.desktop'));
  final executable = Platform.resolvedExecutable;
  const q = '"';
  await file.writeAsString(
    '[Desktop Entry]\n'
    'Type=Application\n'
    'Version=1.0\n'
    'Name=$label\n'
    'Exec=$q$executable$q $q$route$q\n'
    'Icon=$iconPath\n'
    'Terminal=false\n'
    'Categories=Network;\n',
    flush: true,
  );
  try {
    await Process.run('chmod', ['+x', file.path]);
    await Process.run('gio', ['set', file.path, 'metadata::trusted', 'true']);
  } catch (_) {}
  return true;
}

Future<bool> _createMacShortcut(
  String shortcutId,
  String label,
  String route,
  String iconPath,
) async {
  final desktop = await _desktopDirectory();
  if (desktop == null) return false;
  final file = File(p.join(desktop, '${_safeName(label, 'Masiro')}.webloc'));
  await file.writeAsString(
    '<?xml version="1.0" encoding="UTF-8"?>\n'
    '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" '
    '"http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n'
    '<plist version="1.0"><dict><key>URL</key><string>$route</string></dict></plist>\n',
    flush: true,
  );
  try {
    await const MethodChannel('com.qingnovel.masiro/desktop_shortcut')
        .invokeMethod<void>('setFileIcon', {
      'path': file.path,
      'icon': iconPath,
    });
  } catch (_) {
  }
  return true;
}
