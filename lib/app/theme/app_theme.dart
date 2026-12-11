import 'package:dropmate/app/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Central Material 3 theme configuration for DropMate.
abstract final class AppTheme {
  /// Light theme configuration.
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.seed),
  );

  /// Dark theme configuration.
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: Brightness.dark,
    ),
  );
}
