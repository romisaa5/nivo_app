/// Clean sealed wrapper representing either a network [ApiSuccess] value or
/// a user-friendly [ApiFailure].
sealed class ApiResult<T> {
  const ApiResult();

  bool get isSuccess => this is ApiSuccess<T>;

  T? get dataOrNull => switch (this) {
        ApiSuccess<T>(:final data) => data,
        ApiFailure<T>() => null,
      };

  R when<R>({
    required R Function(T data) success,
    required R Function(ApiFailure<T> failure) failure,
  }) {
    return switch (this) {
      ApiSuccess<T>(:final data) => success(data),
      final ApiFailure<T> err => failure(err),
    };
  }
}

final class ApiSuccess<T> extends ApiResult<T> {
  const ApiSuccess(this.data);

  final T data;
}

final class ApiFailure<T> extends ApiResult<T> {
  const ApiFailure({
    required this.message,
    this.statusCode,
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final bool isNetworkError;
}
