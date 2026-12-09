// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'android_layout_setting.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AndroidLayoutSetting)
final androidLayoutSettingProvider = AndroidLayoutSettingProvider._();

final class AndroidLayoutSettingProvider
    extends $NotifierProvider<AndroidLayoutSetting, bool> {
  AndroidLayoutSettingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'androidLayoutSettingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$androidLayoutSettingHash();

  @$internal
  @override
  AndroidLayoutSetting create() => AndroidLayoutSetting();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$androidLayoutSettingHash() =>
    r'aebae2f0e3bc3148725314081f0b12a5a74fd603';

abstract class _$AndroidLayoutSetting extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
