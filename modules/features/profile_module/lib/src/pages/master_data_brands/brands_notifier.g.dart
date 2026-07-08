// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brands_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BrandsNotifier)
const brandsProvider = BrandsNotifierProvider._();

final class BrandsNotifierProvider
    extends $AsyncNotifierProvider<BrandsNotifier, List<MdBrandEntity>?> {
  const BrandsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brandsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$brandsNotifierHash();

  @$internal
  @override
  BrandsNotifier create() => BrandsNotifier();
}

String _$brandsNotifierHash() => r'c6ba4614e7fbfcb8e2d4ab2c8f02a5c0b9d32501';

abstract class _$BrandsNotifier extends $AsyncNotifier<List<MdBrandEntity>?> {
  FutureOr<List<MdBrandEntity>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<MdBrandEntity>?>, List<MdBrandEntity>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<MdBrandEntity>?>,
                List<MdBrandEntity>?
              >,
              AsyncValue<List<MdBrandEntity>?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
