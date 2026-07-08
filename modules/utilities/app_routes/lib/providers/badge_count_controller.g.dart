// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'badge_count_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(badgeCount)
const badgeCountProvider = BadgeCountProvider._();

final class BadgeCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  const BadgeCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'badgeCountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$badgeCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return badgeCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$badgeCountHash() => r'545658b2e7d395053b1c8c48a3295f7c93d7dbf9';
