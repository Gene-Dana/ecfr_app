import 'dart:async';
import 'dart:developer' as developer;

import 'package:ecfr_app/agency_history/agency_history.dart';
import 'package:ecfr_app/agency_history/view/agency_history_page.dart';
import 'package:ecfr_app/app_bloc_observer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:ecfr_app/monthly_ingest/view/monthly_ingest_page.dart';
import 'package:ecfr_app/monthly_ingest/bloc/monthly_ingest_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const host = String.fromEnvironment('ECFR_HOST', defaultValue: 'localhost');

  const port = int.fromEnvironment('ECFR_PORT', defaultValue: 50052);

  const webPort = int.fromEnvironment('ECFR_WEB_PORT', defaultValue: 8081);

  const webSecure = bool.fromEnvironment(
    'ECFR_WEB_SECURE',
    defaultValue: false,
  );

  final repository = await GrpcEcfrRepository.connect(
    config: const EcfrConfig(
      host: host,
      port: port,
      webPort: webPort,
      secure: false,
      webSecure: webSecure,
    ),
  );
  Bloc.observer = AppBlocObserver();

  runZonedGuarded(
    () {
      runApp(EcfrApp(repository: repository));
    },
    (error, stackTrace) {
      developer.log(
        'UNHANDLED APP ERROR',
        error: error,
        stackTrace: stackTrace,
      );
    },
  );
}

class EcfrApp extends StatelessWidget {
  const EcfrApp({required this.repository, super.key});

  final EcfrRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eCFR Analytics',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 49, 52, 70),
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: BlocProvider(
          create: (_) =>
              MonthlyIngestionBloc(repository: repository)
                ..add(const MonthlyJobsRequested()),
          child: const MonthlyIngestionPage(),
        ),
      ),
    );
  }
}
