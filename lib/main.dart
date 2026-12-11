import 'package:dropmate/app/app.dart';
import 'package:dropmate/app/bloc/app_bloc_observer.dart';
import 'package:dropmate/app/di/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await initDependencies();
  runApp(const DropMateApp());
}
