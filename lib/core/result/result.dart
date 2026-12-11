import 'package:dropmate/core/error/failures.dart';
import 'package:equatable/equatable.dart';

/// Represents the outcome of an operation that either succeeds with [T] or
/// fails with a domain [Failure].
sealed class Result<T> extends Equatable {
  const Result();

  /// Creates a successful [Result] carrying [data].
  const factory Result.success(T data) = Success<T>;

  /// Creates a failed [Result] carrying [failure].
  const factory Result.failure(Failure failure) = ResultFailure<T>;

  /// Whether this outcome is a [Success].
  bool get isSuccess => this is Success<T>;

  /// Whether this outcome is a [ResultFailure].
  bool get isFailure => this is ResultFailure<T>;

  /// Transforms either outcome into [R] using [onSuccess] or [onFailure].
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure failure) onFailure,
  }) {
    return switch (this) {
      Success<T>(:final data) => onSuccess(data),
      ResultFailure<T>(:final failure) => onFailure(failure),
    };
  }
}

/// Successful outcome wrapping [data].
final class Success<T> extends Result<T> {
  /// Creates a [Success] outcome.
  const Success(this.data);

  /// The returned value.
  final T data;

  @override
  List<Object?> get props => [data];
}

/// Failed outcome wrapping a domain [Failure].
final class ResultFailure<T> extends Result<T> {
  /// Creates a [ResultFailure] outcome.
  const ResultFailure(this.failure);

  /// The domain failure describing why the operation failed.
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
