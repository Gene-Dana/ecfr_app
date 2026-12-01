import 'package:ecfr_app/dashboard/bloc/dashboard_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('eCFR Regulatory Dashboard')),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state.status == DashboardStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Unable to load dashboard: ${state.error}'),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.storage),
                  title: const Text('Current published snapshot'),
                  subtitle: Text(state.snapshot?.id ?? 'None'),
                  trailing: Text(state.snapshot?.status.name ?? ''),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Agencies (${state.agencies.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              ...state.agencies.map(
                (agency) => ListTile(
                  title: Text(agency.name),
                  subtitle: Text(
                    agency.shortName.isEmpty ? agency.slug : agency.shortName,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
