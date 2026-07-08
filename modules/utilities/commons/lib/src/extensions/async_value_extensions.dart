import 'package:flutter/cupertino.dart';
import 'package:third_parties/riverpod.dart';

extension AsyncValueListExtension<T> on AsyncValue<List<T>> {
  Widget whenWithEmpty({
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = false,
    bool skipError = false,
    required Widget Function() loading,
    required Widget Function(Object, StackTrace?) error,
    required Widget Function() empty,
    required Widget Function(List<T> data) data,
  }) {
    return when(
      skipError: skipError,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipLoadingOnReload: skipLoadingOnReload,
      loading: loading,
      error: error,
      data: (value) => value.isEmpty ? empty() : data(value),
    );
  }
}

extension AsyncValueListNullExtension<T> on AsyncValue<List<T>?> {
  Widget whenWithEmpty({
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = false,
    bool skipError = false,
    required Widget Function() loading,
    required Widget Function(Object, StackTrace?) error,
    required Widget Function() empty,
    required Widget Function(List<T> data) data,
  }) {
    return when(
      skipError: skipError,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipLoadingOnReload: skipLoadingOnReload,
      loading: loading,
      error: error,
      data: (value) => (value ?? []).isEmpty ? empty() : data(value ?? []),
    );
  }
}

extension AsyncValueExtension<T> on AsyncValue<T?> {
  Widget whenWithEmpty({
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = false,
    bool skipError = false,
    required Widget Function() loading,
    required Widget Function(Object, StackTrace?) error,
    required Widget Function() empty,
    required Widget Function(T data) data,
  }) {
    return when(
      skipError: skipError,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipLoadingOnReload: skipLoadingOnReload,
      loading: loading,
      error: error,
      data: (value) => value == null ? empty() : data(value),
    );
  }
}
