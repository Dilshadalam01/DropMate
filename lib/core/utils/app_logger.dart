import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Lightweight debug logger backed by `dart:developer`.
abstract final class AppLogger {
  /// Logs a diagnostic [message] in debug builds only.
  static void debug(
    String message, {
    String name = 'DropMate',
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;
    developer.log(message, name: name, error: error, stackTrace: stackTrace);
  }

  /// Logs an error [message] along with optional [error] and [stackTrace].
  static void error(
    String message, {
    String name = 'DropMate',
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;
    developer.log(
      message,
      name: name,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
