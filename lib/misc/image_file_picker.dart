import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import 'package:masiro/di/get_it.dart';
import 'package:masiro/misc/platform.dart';

const _filesChannel = MethodChannel('com.qingnovel.masiro/files');

const _imageExtensions = {'png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp'};

/// 选一张图片；取消时返回 `null`。
///
/// Android 用系统的照片选择器（不需要存储权限），[extensions] 以外的格式
/// （如 HEIC）会先转成 JPEG / PNG；其他平台用文件选择器。
Future<XFile?> pickImageFile({
  required List<String> extensions,
  bool? usePhotoPicker,
}) async {
  if (usePhotoPicker ?? isAndroid) {
    try {
      final path = await _filesChannel.invokeMethod<String>('pickImage', {
        'extensions': extensions,
      });
      return path == null ? null : XFile(path);
    } on PlatformException catch (error) {
      // 系统没有照片选择器或读取失败：退回文件选择器。
      getIt<Logger>().w('photo picker failed: ${error.code}');
    }
  }
  return openFile(
    acceptedTypeGroups: [XTypeGroup(label: 'images', extensions: extensions)],
  );
}

/// 网页 `<input type="file">` 的 accept 是否只接受图片。
bool acceptsOnlyImages(Iterable<String> acceptTypes) {
  final types = acceptTypes
      .expand((type) => type.split(','))
      .map((type) => type.trim().toLowerCase())
      .where((type) => type.isNotEmpty)
      .toList();
  return types.isNotEmpty &&
      types.every(
        (type) =>
            type.startsWith('image/') ||
            (type.startsWith('.') &&
                _imageExtensions.contains(type.substring(1))),
      );
}
