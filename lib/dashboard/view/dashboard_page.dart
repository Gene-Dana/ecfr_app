import 'dart:developer' as developer;

import 'package:ecfr_app/dashboard/bloc/dashboard_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state.status == DashboardStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.error != null) {
          return Scaffold(
            appBar: AppBar(title: const Text('eCFR Regulatory Dashboard')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Unable to load dashboard: ${state.error}'),
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('eCFR Regulatory Dashboard'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: Card(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: ListTile(
                  leading: const Icon(Icons.storage),
                  title: const Text('Current published snapshot'),
                  subtitle: Text(
                    state.snapshot?.publishedAt == null
                        ? 'Publication date unavailable'
                        : 'Published: ${state.snapshot!.publishedAt!.toLocal()}',
                  ),
                  trailing: Text(state.snapshot?.status.name ?? ''),
                ),
              ),
            ),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: state.agencies.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'Agencies (${state.agencies.length})',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                );
              }

              final agency = state.agencies[index - 1];

              final metric = state.metrics.firstWhere(
                (metric) => metric.agencyId == agency.id,
              );

              return ListTile(
                title: Text(agency.name),
                subtitle: Text(
                  '${agency.shortName.isEmpty ? agency.slug : agency.shortName}'
                  ' • ${metric.wordCount} words',
                ),
              );
            },
          ),
        );
      },
    );
  }
}
