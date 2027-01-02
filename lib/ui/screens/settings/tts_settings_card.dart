import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/router.dart';

/// 设置页入口：听书与 TTS。
class TtsSettingsCard extends StatelessWidget {
  const TtsSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: ListTile(
        onTap: () => context.push(RoutePath.ttsSettings),
        leading: const Icon(Icons.headphones_rounded),
        title: Text(context.localizations().ttsTitle),
        subtitle: Text(context.localizations().ttsCardSubtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
