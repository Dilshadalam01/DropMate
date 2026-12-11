import 'package:material_ui/material_ui.dart';

/// Convenience getters on [BuildContext] for theme and viewport metadata.
extension BuildContextX on BuildContext {
  /// Nearest [ThemeData] in the widget tree.
  ThemeData get theme => Theme.of(this);

  /// Active [ColorScheme] from the nearest [ThemeData].
  ColorScheme get colorScheme => theme.colorScheme;

  /// Active [TextTheme] from the nearest [ThemeData].
  TextTheme get textTheme => theme.textTheme;

  /// Current viewport [Size] from [MediaQuery].
  Size get screenSize => MediaQuery.sizeOf(this);
}
