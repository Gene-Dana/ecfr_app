import 'dart:developer' as developer;

import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);

    developer.log('Closed: ${bloc.runtimeType}', name: 'BLOC CLOSE');
  }

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);

    developer.log(
      'Created: ${bloc.runtimeType} state.${bloc.state}',
      name: 'BLOC CREATE',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);

    developer.log(
      '$error',
      name: 'BLOC ERROR: ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);

    developer.log('$event', name: 'BLOC EVENT: ${bloc.runtimeType}');
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);

    developer.log('$transition', name: 'BLOC TRANSITION: ${bloc.runtimeType}');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);

    developer.log('$change', name: 'BLOC CHANGE: ${bloc.runtimeType}');
  }
}
