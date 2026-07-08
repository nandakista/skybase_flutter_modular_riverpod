import 'package:design_system/design_system.dart';
import 'package:third_parties/data.dart';

part 'pagination_state.freezed.dart';

@freezed
sealed class PaginationState<T> with _$PaginationState<T> {
  const factory PaginationState({
    @Default([]) List<T> items,
    @Default(PagingState.initial) PagingState paginationState,
    @Default(1) int currentPage,
    @Default(false) bool allLoaded,
    String? error,
  }) = _PaginationState<T>;
}