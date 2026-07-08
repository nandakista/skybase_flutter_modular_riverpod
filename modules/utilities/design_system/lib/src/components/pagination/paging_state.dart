enum PagingState {
  initial,
  loading,
  loadingMore,
  empty,
  success,
  error,
  errorMore,
}

extension PaginationStateExt on PagingState {
  bool get isInitial => this == PagingState.initial;

  bool get isLoading => this == PagingState.loading;

  bool get isLoadingMore => this == PagingState.loadingMore;

  bool get isEmpty => this == PagingState.empty;

  bool get isSuccess => this == PagingState.success;

  bool get isError => this == PagingState.error;

  bool get isErrorMore => this == PagingState.errorMore;
}
