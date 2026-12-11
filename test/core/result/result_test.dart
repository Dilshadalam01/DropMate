import 'package:dropmate/core/error/failures.dart';
import 'package:dropmate/core/result/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Result.success exposes data and equality', () {
    const first = Result.success('ok');
    const second = Result.success('ok');

    expect(first.isSuccess, isTrue);
    expect(first.isFailure, isFalse);
    expect(first, equals(second));
    expect(
      first.fold(
        onSuccess: (data) => data,
        onFailure: (failure) => failure.message,
      ),
      'ok',
    );
  });

  test('Result.failure exposes failure and equality', () {
    const failure = ServerFailure('Down', '503');
    const first = Result<String>.failure(failure);
    const second = Result<String>.failure(ServerFailure('Down', '503'));

    expect(first.isSuccess, isFalse);
    expect(first.isFailure, isTrue);
    expect(first, equals(second));
    expect(
      first.fold(
        onSuccess: (data) => data,
        onFailure: (err) => '${err.code}:${err.message}',
      ),
      '503:Down',
    );
  });
}
