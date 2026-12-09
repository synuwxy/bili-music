import 'package:bilimusic/core/settings/app_settings_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'android_layout_setting.g.dart';

@riverpod
class AndroidLayoutSetting extends _$AndroidLayoutSetting {
  static const String _key = 'app.appearance.android_four_tab_layout';

  @override
  bool build() =>
      ref.read(appSettingsStoreProvider).readBool(_key, defaultValue: false);

  Future<void> setEnabled(bool enabled) async {
    await ref.read(appSettingsStoreProvider).writeBool(_key, enabled);
    if (ref.mounted) {
      state = enabled;
    }
  }
}
