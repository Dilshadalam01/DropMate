import 'package:dropmate/app/di/injection_container.dart';
import 'package:dropmate/app/theme/theme_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() async {
    await resetDependencies();
  });

  tearDown(() async {
    await resetDependencies();
  });

  test('initDependencies registers ThemeCubit factory cleanly', () async {
    await initDependencies();

    expect(sl.isRegistered<ThemeCubit>(), isTrue);

    final first = sl<ThemeCubit>();
    final second = sl<ThemeCubit>();
    expect(identical(first, second), isFalse);

    await first.close();
    await second.close();
  });

  test('initDependencies is safe when invoked repeatedly', () async {
    await initDependencies();
    await initDependencies();

    expect(sl.isRegistered<ThemeCubit>(), isTrue);
  });
}
