// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_brand_types_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getBrandTypesUsecase)
const getBrandTypesUsecaseProvider = GetBrandTypesUsecaseProvider._();

final class GetBrandTypesUsecaseProvider
    extends
        $FunctionalProvider<
          GetBrandTypesUsecase,
          GetBrandTypesUsecase,
          GetBrandTypesUsecase
        >
    with $Provider<GetBrandTypesUsecase> {
  const GetBrandTypesUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getBrandTypesUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getBrandTypesUsecaseHash();

  @$internal
  @override
  $ProviderElement<GetBrandTypesUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetBrandTypesUsecase create(Ref ref) {
    return getBrandTypesUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetBrandTypesUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetBrandTypesUsecase>(value),
    );
  }
}

String _$getBrandTypesUsecaseHash() =>
    r'bd5f9ba48a42c19924deda1583db77b6271eacbf';
