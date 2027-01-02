import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:masiro/data/database/dao/user_dao.dart';
import 'package:masiro/di/get_it.dart';
import 'package:masiro/misc/backup.dart';
import 'package:masiro/misc/platform.dart';

/// 鸿蒙端云文件协同：把轻量备份快照写入应用的云端目录。
class CloudSyncService {
  CloudSyncService._();

  static final CloudSyncService instance = CloudSyncService._();
  static const MethodChannel _channel =
      MethodChannel('com.qingnovel.masiro/cloud_sync');
  static const String _fileName = 'masiro-cloud-sync.txt';
  static const String _password = 'masiro-cloud-sync-v1';

  Future<String?> _cloudDir() async {
    if (!isOhos) return null;
    try {
      final dir = await _channel.invokeMethod<String>('getCloudFileDir');
      if (dir == null || dir.isEmpty) return null;
      return dir;
    } catch (_) {
      return null;
    }
  }

  Future<void> restoreIfNeeded() async {
    if (!isOhos) return;
    try {
      final dir = await _cloudDir();
      if (dir == null) return;
      final file = File('$dir/$_fileName');
      if (!await file.exists()) return;
      final users = await getIt<UserDao>().getUserList();
      if (users.isNotEmpty) return;
      final content = await file.readAsString();
      if (content.trim().isEmpty) return;
      await BackupService.import(content: content, password: _password);
    } catch (_) {
    }
  }

  Future<void> sync() async {
    if (!isOhos) return;
    try {
      final dir = await _cloudDir();
      if (dir == null) return;
      final content = await BackupService.export(password: _password);
      final file = File('$dir/$_fileName');
      await file.parent.create(recursive: true);
      final temp = File('$dir/$_fileName.tmp');
      await temp.writeAsString(content, flush: true);
      await temp.rename(file.path);
    } catch (_) {
    }
  }
}
