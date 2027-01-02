import 'package:flutter/material.dart';
import 'package:masiro/misc/context.dart';
import 'package:masiro/misc/desktop_close_behavior.dart';
import 'package:masiro/misc/platform.dart';
import 'package:masiro/misc/toast.dart';

class DesktopCloseBehaviorCard extends StatefulWidget {
  const DesktopCloseBehaviorCard({super.key});

  @override
  State<DesktopCloseBehaviorCard> createState() =>
      _DesktopCloseBehaviorCardState();
}

class _DesktopCloseBehaviorCardState extends State<DesktopCloseBehaviorCard> {
  DesktopCloseAction? _remembered;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final remembered = await DesktopCloseBehavior.loadRemembered();
    if (!mounted) return;
    setState(() {
      _remembered = remembered;
      _loading = false;
    });
  }

  Future<void> _reset() async {
    await DesktopCloseBehavior.reset();
    if (!mounted) return;
    setState(() => _remembered = null);
    context.localizations().closeBehaviorResetDone.toast();
  }

  @override
  Widget build(BuildContext context) {
    if (!isDesktop) return const SizedBox.shrink();
    final l = context.localizations();
    final value = _remembered;
    final subtitle = switch (value) {
      DesktopCloseAction.minimize => l.closeBehaviorMinimize,
      DesktopCloseAction.exit => l.closeBehaviorExit,
      null => l.closeBehaviorAsk,
    };
    return Card(
      clipBehavior: Clip.hardEdge,
      child: ListTile(
        leading: const Icon(Icons.close_rounded),
        title: Text(l.closeBehaviorTitle),
        subtitle: Text(subtitle),
        trailing: TextButton(
          onPressed: _loading || value == null ? null : _reset,
          child: Text(l.reset),
        ),
      ),
    );
  }
}
