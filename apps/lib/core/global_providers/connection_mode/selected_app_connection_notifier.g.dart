// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_app_connection_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedAppConnectionNotifier)
const selectedAppConnectionProvider = SelectedAppConnectionNotifierProvider._();

final class SelectedAppConnectionNotifierProvider
    extends $NotifierProvider<SelectedAppConnectionNotifier, AppConnection> {
  const SelectedAppConnectionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedAppConnectionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedAppConnectionNotifierHash();

  @$internal
  @override
  SelectedAppConnectionNotifier create() => SelectedAppConnectionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConnection value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConnection>(value),
    );
  }
}

String _$selectedAppConnectionNotifierHash() =>
    r'a3925aaee6881e8ca7ff782442059d3a32df3ba6';

abstract class _$SelectedAppConnectionNotifier
    extends $Notifier<AppConnection> {
  AppConnection build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AppConnection, AppConnection>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppConnection, AppConnection>,
              AppConnection,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
