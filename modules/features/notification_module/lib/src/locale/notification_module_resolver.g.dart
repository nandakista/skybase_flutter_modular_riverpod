// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notification Module module locale resolver.
///
/// Manages locale state for the notification_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(notification_moduleResolverProvider);
/// Text(locale.translations.screenTitles.notification_module);
/// ```

@ProviderFor(NotificationModuleResolver)
const notificationModuleResolverProvider =
    NotificationModuleResolverProvider._();

/// Notification Module module locale resolver.
///
/// Manages locale state for the notification_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(notification_moduleResolverProvider);
/// Text(locale.translations.screenTitles.notification_module);
/// ```
final class NotificationModuleResolverProvider
    extends $NotifierProvider<NotificationModuleResolver, AppLocale> {
  /// Notification Module module locale resolver.
  ///
  /// Manages locale state for the notification_module module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(notification_moduleResolverProvider);
  /// Text(locale.translations.screenTitles.notification_module);
  /// ```
  const NotificationModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationModuleResolverHash();

  @$internal
  @override
  NotificationModuleResolver create() => NotificationModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$notificationModuleResolverHash() =>
    r'58107466910156013bd67ec3dfd4f7ea2bf37149';

/// Notification Module module locale resolver.
///
/// Manages locale state for the notification_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(notification_moduleResolverProvider);
/// Text(locale.translations.screenTitles.notification_module);
/// ```

abstract class _$NotificationModuleResolver extends $Notifier<AppLocale> {
  AppLocale build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AppLocale, AppLocale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppLocale, AppLocale>,
              AppLocale,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
