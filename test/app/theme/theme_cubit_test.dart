import 'package:dropmate/app/theme/theme_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late ThemeCubit cubit;

  setUp(() {
    cubit = ThemeCubit();
  });

  tearDown(() async {
    await cubit.close();
  });

  test('initial state is ThemeMode.system', () {
    expect(cubit.state, ThemeMode.system);
  });

  test('setThemeMode emits updated ThemeMode', () async {
    final expectation = expectLater(
      cubit.stream,
      emitsInOrder([ThemeMode.light, ThemeMode.dark]),
    );

    cubit.setThemeMode(ThemeMode.light);
    cubit.setThemeMode(ThemeMode.dark);

    await expectation;
  });
}
