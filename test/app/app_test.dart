import 'package:dropmate/app/app.dart';
import 'package:dropmate/app/bloc/app_bloc_observer.dart';
import 'package:dropmate/app/di/injection_container.dart';
import 'package:dropmate/app/router/app_router.dart';
import 'package:dropmate/app/theme/theme_cubit.dart';
import 'package:dropmate/core/constants/app_constants.dart';
import 'package:dropmate/main.dart' as app_main;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUp(() async {
    await resetDependencies();
    await initDependencies();
  });

  tearDown(() async {
    await resetDependencies();
  });

  testWidgets('main initializes observer, DI, and renders DropMateApp', (
    WidgetTester tester,
  ) async {
    await resetDependencies();
    await app_main.main();
    await tester.pump();

    expect(Bloc.observer, isA<AppBlocObserver>());
    expect(find.byType(DropMateApp), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
  });

  testWidgets('DropMateApp boots root shell and reacts to ThemeCubit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DropMateApp());

    expect(find.text(AppConstants.appName), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, AppConstants.appName);
    expect(materialApp.themeMode, ThemeMode.system);

    final BuildContext scaffoldContext = tester.element(find.byType(Scaffold));
    scaffoldContext.read<ThemeCubit>().setThemeMode(ThemeMode.dark);
    await tester.pump();

    final updatedApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(updatedApp.themeMode, ThemeMode.dark);
  });

  testWidgets('AppRouter handles unknown routes gracefully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: '/missing',
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    expect(find.text('Route not found: /missing'), findsOneWidget);
  });
}
