import 'package:design_system/design_system.dart';

abstract mixin class PaginationNotifierMixin<T> {
  int pageSize = 30;

  PaginationState<T> get state;

  set state(PaginationState<T> value);

  Future<List<T>> fetchData({required int page, required int perPage});

  Future<void> refresh() async {
    await load();
  }

  void reset() {
    state = const PaginationState();
  }

  Future<void> load() async {
    state = state.copyWith(
      paginationState: PagingState.loading,
      error: null,
      currentPage: 1,
      allLoaded: false,
    );

    try {
      final items = await fetchData(page: 1, perPage: pageSize);

      state = state.copyWith(
        items: items,
        currentPage: 1,
        paginationState: items.isEmpty
            ? PagingState.empty
            : PagingState.success,
        allLoaded: items.length < pageSize,
      );
    } catch (e) {
      state = state.copyWith(
        paginationState: PagingState.error,
        error: e.toString(),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.allLoaded || state.paginationState.isLoadingMore) {
      return;
    }

    state = state.copyWith(paginationState: PagingState.loadingMore);

    try {
      final nextPage = state.currentPage + 1;

      final newItems = await fetchData(page: nextPage, perPage: pageSize);

      state = state.copyWith(
        items: [...state.items, ...newItems],
        currentPage: nextPage,
        paginationState: PagingState.success,
        allLoaded: newItems.length < pageSize,
      );
    } catch (e) {
      state = state.copyWith(
        paginationState: PagingState.errorMore,
        error: e.toString(),
      );
    }
  }
}
