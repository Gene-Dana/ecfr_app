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

  static const mobileBreakpoint = 768.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppNavigationCubit(),
      child: MaterialApp(
        title: 'eCFR Analytics',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 49, 52, 70),
          ),
          useMaterial3: true,
        ),
        home: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < mobileBreakpoint;

            return BlocBuilder<AppNavigationCubit, AppNavigationState>(
              builder: (context, state) {
                final page = switch (state.currentPage) {
                  AppPage.dashboard => BlocProvider(
                    key: const ValueKey(AppPage.dashboard),
                    create: (_) =>
                        DashboardBloc(repository)
                          ..add(const DashboardRequested()),
                    child: const DashboardPage(),
                  ),
                  AppPage.data => BlocProvider(
                    key: const ValueKey(AppPage.data),
                    create: (_) =>
                        MonthlyIngestionBloc(repository: repository)
                          ..add(const MonthlyJobsRequested()),
                    child: const MonthlyIngestionPage(),
                  ),
                };

                if (isMobile) {
                  return Scaffold(
                    appBar: AppBar(title: const Text('eCFR Analytics')),
                    body: page,
                    bottomNavigationBar: NavigationBar(
                      selectedIndex: state.currentPage == AppPage.dashboard
                          ? 0
                          : 1,
                      onDestinationSelected: (index) {
                        context.read<AppNavigationCubit>().navigateTo(
                          index == 0 ? AppPage.dashboard : AppPage.data,
                        );
                      },
                      destinations: const [
                        NavigationDestination(
                          icon: Icon(Icons.dashboard_outlined),
                          label: 'Dashboard',
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.analytics_outlined),
                          label: 'Data',
                        ),
                      ],
                    ),
                  );
                }

                return Scaffold(
                  body: Row(
                    children: [
                      buildNavigationDrawer(context, state),
                      const VerticalDivider(width: 1),
                      Expanded(child: page),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

enum AppPage { dashboard, data }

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
            leading: const Icon(Icons.analytics_outlined),
            title: const Text('Data'),
            selected: state.currentPage == AppPage.data,
            onTap: () =>
                context.read<AppNavigationCubit>().navigateTo(AppPage.data),
          ),
        ],
      ),
    ),
  );
}
