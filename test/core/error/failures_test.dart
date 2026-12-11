import 'package:dropmate/core/error/exceptions.dart';
import 'package:dropmate/core/error/failures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Failure subclasses compare by message and code', () {
    const a = ServerFailure('Timeout', '408');
    const b = ServerFailure('Timeout', '408');
    const c = NetworkFailure('Timeout', '408');

    expect(a, equals(b));
    expect(a, isNot(equals(c)));
  });

  test('AppException formats message with optional code', () {
    const withoutCode = CacheException('Disk read failed');
    const withCode = ServerException('Bad gateway', '502');

    expect(withoutCode.toString(), 'CacheException: Disk read failed');
    expect(withCode.toString(), 'ServerException(502): Bad gateway');
  });
}
