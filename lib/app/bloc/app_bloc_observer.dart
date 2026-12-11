import 'package:dropmate/core/utils/app_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Global [BlocObserver] for tracing BLoC/Cubit lifecycle and state changes.
class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    AppLogger.debug('onCreate -> ${bloc.runtimeType}', name: 'BLoC');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    AppLogger.debug('onChange(${bloc.runtimeType}) -> $change', name: 'BLoC');
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    AppLogger.debug(
      'onTransition(${bloc.runtimeType}) -> $transition',
      name: 'BLoC',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    AppLogger.error(
      'onError(${bloc.runtimeType})',
      name: 'BLoC',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    AppLogger.debug('onClose -> ${bloc.runtimeType}', name: 'BLoC');
    super.onClose(bloc);
  }
}
