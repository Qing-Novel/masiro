import 'package:flutter/material.dart';
import 'package:masiro/data/repository/model/failure.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/failure_message.dart';

class ErrorMessage extends StatelessWidget {
  /// 归一化后的失败，优先于 [message] 展示。
  final Failure? failure;

  /// 直接展示的原始文案（如路由层抛出的异常），一般不应使用。
  final String? message;

  const ErrorMessage({super.key, this.failure, this.message});

  @override
  Widget build(BuildContext context) {
    final localizations = context.localizations();
    final text = failure?.localizedMessage(localizations) ??
        message ??
        localizations.errorTip;
    return Material(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SelectionArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (failure?.type == FailureType.server) ...[
                  // 图片随应用打包，站点完全连不上时也能显示。
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/icon/icon.png',
                      width: 96,
                      height: 96,
                      cacheWidth: 288,
                      excludeFromSemantics: true,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Text(text, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
