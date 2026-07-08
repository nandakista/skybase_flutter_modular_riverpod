// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BrandTypesNotifier)
const brandTypesProvider = BrandTypesNotifierProvider._();

final class BrandTypesNotifierProvider
    extends
        $NotifierProvider<
          BrandTypesNotifier,
          PaginationState<BrandTypeEntity>
        > {
  const BrandTypesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brandTypesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$brandTypesNotifierHash();

  @$internal
  @override
  BrandTypesNotifier create() => BrandTypesNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PaginationState<BrandTypeEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PaginationState<BrandTypeEntity>>(
        value,
      ),
    );
  }
}

String _$brandTypesNotifierHash() =>
    r'ea52ca9f314767a6d299e95c26a696742f6dbc91';

abstract class _$BrandTypesNotifier
    extends $Notifier<PaginationState<BrandTypeEntity>> {
  PaginationState<BrandTypeEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              PaginationState<BrandTypeEntity>,
              PaginationState<BrandTypeEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                PaginationState<BrandTypeEntity>,
                PaginationState<BrandTypeEntity>
              >,
              PaginationState<BrandTypeEntity>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
