import 'package:dropmate/core/result/result.dart';
import 'package:equatable/equatable.dart';

/// Contract for asynchronous domain use cases returning a [Result].
abstract interface class UseCase<T, Params> {
  /// Executes the use case with the given [params].
  Future<Result<T>> call(Params params);
}

/// Parameter placeholder for use cases that do not require input arguments.
final class NoParams extends Equatable {
  /// Creates a [NoParams] instance.
  const NoParams();

  @override
  List<Object?> get props => const [];
}
