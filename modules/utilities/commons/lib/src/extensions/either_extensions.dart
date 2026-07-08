import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

/// Extension methods for [Either] to simplify error handling.
extension EitherFailureExtensions<L extends Failure, R> on Either<L, R> {
  /// Converts [Either] to [Future] by throwing the failure if left,
  /// or returning the value if right.
  ///
  /// This is useful when you need to convert Either to Future
  /// for use with Riverpod providers or async functions.
  Future<R> toFuture() {
    return fold<Future<R>>((failure) => throw failure, Future.value);
  }

  /// Converts [Either] to [Future] synchronously by throwing the failure if left,
  /// or returning the value if right.
  ///
  /// This is useful when you need to convert Either to a value directly.
  R toValue() {
    return fold<R>((failure) => throw failure, (data) => data);
  }
}

extension FutureEitherFailureExtensions<L extends Failure, R>
    on Future<Either<L, R>> {
  Future<R> toFuture() async {
    final either = await this;
    return either.fold(
      (failure) => Future.error(failure, StackTrace.current),
      (data) => data,
    );
  }
}
