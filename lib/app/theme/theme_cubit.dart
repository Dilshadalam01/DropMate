import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// App-level cubit managing the active [ThemeMode].
class ThemeCubit extends Cubit<ThemeMode> {
  /// Creates a [ThemeCubit] initialized to [ThemeMode.system].
  ThemeCubit() : super(ThemeMode.system);

  /// Updates the application's [ThemeMode].
  void setThemeMode(ThemeMode mode) => emit(mode);
}
