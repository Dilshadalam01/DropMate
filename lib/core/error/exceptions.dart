/// Base exception thrown by data-layer components before mapping to domain failures.
class AppException implements Exception {
  /// Creates an [AppException] with a descriptive [message] and optional [code].
  const AppException(this.message, {this.code});

  /// Human-readable description of the error.
  final String message;

  /// Optional machine-readable error code.
  final String? code;

  @override
  String toString() =>
      code == null ? '$runtimeType: $message' : '$runtimeType($code): $message';
}

/// Exception thrown when a remote service or API request fails.
class ServerException extends AppException {
  /// Creates a [ServerException].
  const ServerException([
    super.message = 'Server error occurred.',
    String? code,
  ]) : super(code: code);
}

/// Exception thrown when local storage or cache access fails.
class CacheException extends AppException {
  /// Creates a [CacheException].
  const CacheException([super.message = 'Cache error occurred.', String? code])
    : super(code: code);
}

/// Exception thrown when network connectivity is unavailable or times out.
class NetworkException extends AppException {
  /// Creates a [NetworkException].
  const NetworkException([
    super.message = 'Network connection unavailable.',
    String? code,
  ]) : super(code: code);
}
