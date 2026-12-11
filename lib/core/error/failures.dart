import 'package:equatable/equatable.dart';

/// Base domain-level failure returned across repository and use case boundaries.
///
/// Features should extend [Failure] for feature-specific failure cases rather
/// than leaking data-layer exceptions into the domain or presentation layers.
abstract class Failure extends Equatable {
  /// Creates a [Failure] with a user-safe [message] and optional [code].
  const Failure(this.message, {this.code});

  /// Descriptive message representing the failure reason.
  final String message;

  /// Optional error identifier for programmatic handling.
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

/// Failure representing an error returned by a remote backend or service.
class ServerFailure extends Failure {
  /// Creates a [ServerFailure].
  const ServerFailure([
    super.message = 'Server failure occurred.',
    String? code,
  ]) : super(code: code);
}

/// Failure representing an error accessing local cache or persistent storage.
class CacheFailure extends Failure {
  /// Creates a [CacheFailure].
  const CacheFailure([super.message = 'Cache failure occurred.', String? code])
    : super(code: code);
}

/// Failure representing missing or unstable network connectivity.
class NetworkFailure extends Failure {
  /// Creates a [NetworkFailure].
  const NetworkFailure([
    super.message = 'No internet connection.',
    String? code,
  ]) : super(code: code);
}

/// Fallback failure for unhandled or unexpected runtime errors.
class UnexpectedFailure extends Failure {
  /// Creates an [UnexpectedFailure].
  const UnexpectedFailure([
    super.message = 'An unexpected error occurred.',
    String? code,
  ]) : super(code: code);
}
