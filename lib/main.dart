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

import 'dashboard/dashboard.dart';

Future<void> main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      const host = String.fromEnvironment(
        'ECFR_HOST',
        defaultValue: 'localhost',
      );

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
    return BlocProvider(
      create: (context) => AppNavigationCubit(),
      child: MaterialApp(
        title: 'eCFR Analytics',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 49, 52, 70),
          ),
          useMaterial3: true,
        ),

        home: BlocBuilder<AppNavigationCubit, AppNavigationState>(
          builder: (context, state) {
            return Scaffold(
              body: Row(
                children: [
                  buildNavigationDrawer(context, state),
                  const VerticalDivider(width: 1),
                  Expanded(
                    child: switch (state.currentPage) {
                      AppPage.dashboard => BlocProvider(
                        create: (_) =>
                            DashboardBloc(repository)
                              ..add(const DashboardRequested()),
                        child: const DashboardPage(),
                      ),

                      AppPage.agencies => BlocProvider(
                        create: (_) =>
                            MonthlyIngestionBloc(repository: repository)
                              ..add(const MonthlyJobsRequested()),
                        child: const MonthlyIngestionPage(),
                      ),
                      AppPage.analytics => BlocProvider(
                        create: (_) => DashboardBloc(repository),
                        child: const DashboardPage(),
                      ),
                      AppPage.integrity => BlocProvider(
                        create: (_) => DashboardBloc(repository),
                        child: const DashboardPage(),
                      ),
                    },
                  ),
                ],
              ),

              // body: BlocProvider(
              //   create: (_) =>
              //       MonthlyIngestionBloc(repository: repository)
              //         ..add(const MonthlyJobsRequested()),
              // child: const MonthlyIngestionPage(),
            );
            // );
          },
        ),
      ),
    );
  }
}

enum AppPage { dashboard, agencies, analytics, integrity }

class AppNavigationState {
  const AppNavigationState(this.currentPage);

  final AppPage currentPage;

  // Widget get page {
  //   switch (currentPage) {
  //     case AppPage.dashboard:
  //       return const Center(child: Text('Dashboard'));
  //     case AppPage.agencies:
  //       return const Center(child: Text('Agencies'));
  //     case AppPage.analytics:
  //       return const Center(child: Text('Analytics'));
  //     case AppPage.integrity:
  //       return const Center(child: Text('Integrity'));
  //   }
  // }
}

class AppNavigationCubit extends Cubit<AppNavigationState> {
  AppNavigationCubit() : super(const AppNavigationState(AppPage.dashboard));

  void navigateTo(AppPage page) {
    emit(AppNavigationState(page));
  }
}

Widget buildNavigationDrawer(BuildContext context, AppNavigationState state) {
  return SizedBox(
    width: 260,
    child: Drawer(
      elevation: 0,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            child: Text('eCFR Analytics', style: TextStyle(fontSize: 20)),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard_outlined),
            title: const Text('Dashboard'),
            selected: state.currentPage == AppPage.dashboard,
            onTap: () => context.read<AppNavigationCubit>().navigateTo(
              AppPage.dashboard,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_outlined),
            title: const Text('Agencies'),
            selected: state.currentPage == AppPage.agencies,
            onTap: () =>
                context.read<AppNavigationCubit>().navigateTo(AppPage.agencies),
          ),
          ListTile(
            leading: const Icon(Icons.analytics_outlined),
            title: const Text('Analytics'),
            selected: state.currentPage == AppPage.analytics,
            onTap: () => context.read<AppNavigationCubit>().navigateTo(
              AppPage.analytics,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.verified_outlined),
            title: const Text('Integrity'),
            selected: state.currentPage == AppPage.integrity,
            onTap: () => context.read<AppNavigationCubit>().navigateTo(
              AppPage.integrity,
            ),
          ),
        ],
      ),
    ),
  );
}
