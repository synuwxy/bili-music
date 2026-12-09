import 'package:bilimusic/feature/android_layout/logic/android_layout_setting.dart';
import 'package:bilimusic/feature/setting/ui/settings_group.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

bool get supportsAndroidLayoutTheme =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

class AndroidLayoutTheme extends ConsumerWidget {
  const AndroidLayoutTheme({super.key, required this.child});

  final Widget child;

  static bool isAvailable(BuildContext context) => _scopeOf(context) != null;

  static bool isFourTab(BuildContext context) =>
      _scopeOf(context)?.fourTab ?? false;

  static _AndroidLayoutScope? _scopeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AndroidLayoutScope>();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _AndroidLayoutScope(
    fourTab: ref.watch(androidLayoutSettingProvider),
    child: child,
  );
}

class _AndroidLayoutScope extends InheritedWidget {
  const _AndroidLayoutScope({required this.fourTab, required super.child});

  final bool fourTab;

  @override
  bool updateShouldNotify(_AndroidLayoutScope oldWidget) =>
      fourTab != oldWidget.fourTab;
}

class AndroidLayoutThemeSetting extends ConsumerWidget {
  const AndroidLayoutThemeSetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RadioGroup<bool>(
      groupValue: AndroidLayoutTheme.isFourTab(context),
      onChanged: (bool? value) async {
        if (value == null) return;
        try {
          await ref
              .read(androidLayoutSettingProvider.notifier)
              .setEnabled(value);
        } on Object {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('布局主题保存失败，请重试')));
          }
        }
      },
      child: const SettingsGroup(
        title: '布局主题',
        children: <Widget>[
          RadioListTile<bool>(value: false, title: Text('原版布局')),
          RadioListTile<bool>(value: true, title: Text('四栏布局')),
        ],
      ),
    );
  }
}
