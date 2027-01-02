import 'package:flutter/material.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/hds_nav_service.dart';
import 'package:masiro/misc/platform.dart';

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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          Localizations.localeOf(context).languageCode.startsWith('zh')
              ? '修改后重启应用生效'
              : 'Restart the app to apply this change',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!isOhos || !HdsNavService.instance.supported) {
      return const SizedBox.shrink();
    }
    final zh = Localizations.localeOf(context).languageCode.startsWith('zh');
    return Card(
      child: SwitchListTile(
        secondary: const Icon(Icons.auto_awesome_outlined),
        title: Text(zh ? '鸿蒙沉浸光感导航栏' : 'HarmonyOS immersive navigation bar'),
        subtitle: Text(
          zh
              ? '使用鸿蒙原生悬浮页签栏与沉浸光感\n需鸿蒙 6.1.0 以上（API 23+），修改后重启应用生效'
              : 'Use the native floating HarmonyOS tab bar with immersive light\nRequires HarmonyOS 6.1.0+ (API 23+); restart to apply',
        ),
        value: HdsNavService.instance.enabled,
        onChanged: _toggle,
      ),
    );
  }
}
