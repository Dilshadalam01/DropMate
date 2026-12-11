import 'package:dropmate/app/router/app_routes.dart';
import 'package:dropmate/core/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Central route generator for DropMate.
abstract final class AppRouter {
  /// Resolves application routes from [RouteSettings].
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.root:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const _BootstrapShell(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => _UnknownRouteShell(routeName: settings.name),
        );
    }
  }
}

/// Minimal app shell displayed until feature modules and UI screens are added.
class _BootstrapShell extends StatelessWidget {
  const _BootstrapShell();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text(AppConstants.appName)));
  }
}

class _UnknownRouteShell extends StatelessWidget {
  const _UnknownRouteShell({this.routeName});

  final String? routeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Route not found: ${routeName ?? 'unknown'}')),
    );
  }
}
