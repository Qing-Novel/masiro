import 'package:flutter/material.dart';
import 'package:masiro/misc/context.dart';

/// 告知已在电子书设备上自动开启无动画模式；返回是否前往设置。
Future<bool> showEinkNoticeDialog(BuildContext context) async {
  final openSettings = await showDialog<bool>(
    context: context,
    builder: (context) {
      final l = context.localizations();
      return AlertDialog(
        scrollable: true,
        icon: const Icon(Icons.chrome_reader_mode_outlined),
        title: Text(l.einkNoticeTitle),
        content: Text('${l.einkNoticeBody}\n\n${l.reduceMotionDescription}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.readerPageTurnReduceMotionOpen),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.gotIt),
          ),
        ],
      );
    },
  );
  return openSettings ?? false;
}
