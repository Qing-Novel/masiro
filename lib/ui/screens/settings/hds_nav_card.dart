import 'package:flutter/material.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/hds_nav_service.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/toast.dart';

/// 鸿蒙 API 23+ 原生 HDS 悬浮底部页签开关。
class HdsNavCard extends StatefulWidget {
  const HdsNavCard({super.key});

  @override
  State<HdsNavCard> createState() => _HdsNavCardState();
}

class _HdsNavCardState extends State<HdsNavCard> {
  Future<void> _toggle(bool value) async {
    await HdsNavService.instance.setEnabled(value);
    if (!mounted) return;
    setState(() {});
    context.localizations().restartToApply.toast();
  }

  @override
  Widget build(BuildContext context) {
    if (!isOhos || !HdsNavService.instance.supported) {
      return const SizedBox.shrink();
    }
    return Card(
      child: SwitchListTile(
        secondary: const Icon(Icons.auto_awesome_outlined),
        title: Text(context.localizations().hdsNavTitle),
        subtitle: Text(
          context.localizations().hdsNavHint,
        ),
        value: HdsNavService.instance.configuredEnabled,
        onChanged: _toggle,
      ),
    );
  }
}
