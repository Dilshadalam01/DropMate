import 'package:dropmate/app/theme/theme_cubit.dart';
import 'package:get_it/get_it.dart';

/// Global service locator instance.
final GetIt sl = GetIt.instance;

/// Initializes application, core, and feature dependencies.
Future<void> initDependencies() async {
  _registerAppDependencies();
  _registerCoreDependencies();
  _registerFeatureDependencies();
}

/// Resets all registered dependencies, primarily for isolated testing.
Future<void> resetDependencies() => sl.reset();

void _registerAppDependencies() {
  if (!sl.isRegistered<ThemeCubit>()) {
    sl.registerFactory<ThemeCubit>(ThemeCubit.new);
  }
}

void _registerCoreDependencies() {
  // Register shared infrastructure (e.g., network/storage clients) here.
}

void _registerFeatureDependencies() {
  // Delegate per-feature registrations to each feature's DI setup function.
}
