import 'package:dropmate/app/di/injection_container.dart';
import 'package:dropmate/app/router/app_router.dart';
import 'package:dropmate/app/router/app_routes.dart';
import 'package:dropmate/app/theme/app_theme.dart';
import 'package:dropmate/app/theme/theme_cubit.dart';
import 'package:dropmate/core/constants/app_constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget of the DropMate application.
class DropMateApp extends StatelessWidget {
  /// Creates the root [DropMateApp].
  const DropMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (_) => sl<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            initialRoute: AppRoutes.root,
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
