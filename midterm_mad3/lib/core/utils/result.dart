import '../error/failures.dart';

/// A tiny Either-style type so use cases can return "success or failure"
/// without throwing. Avoids pulling in the `dartz` package.
sealed class Result<T> {
  const Result();

  /// Fold both cases into a single value — handy in Providers.
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    final self = this;
    if (self is Success<T>) return success(self.data);
    return failure((self as Err<T>).failure);
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Err<T> extends Result<T> {
  final Failure failure;
  const Err(this.failure);
}
