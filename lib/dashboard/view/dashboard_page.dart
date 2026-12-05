// import 'package:ecfr_app/dashboard/bloc/dashboard_bloc.dart';
// import 'package:ecfr_repository/ecfr_repository.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DashboardBloc, DashboardState>(
//       builder: (context, state) {
//         if (state.status == DashboardStatus.loading) {
//           return const Scaffold(
//             body: Center(child: CircularProgressIndicator()),
//           );
//         }

//         if (state.error != null) {
//           return Scaffold(
//             appBar: AppBar(title: const Text('eCFR Regulatory Dashboard')),
//             body: Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Text('Unable to load dashboard: ${state.error}'),
//               ),
//             ),
//           );
//         }

//         final publishedSnapshots = state.snapshots
//             .where((snapshot) => snapshot.status == SnapshotStatus.published)
//             .toList();

//         return Scaffold(
//           appBar: AppBar(
//             title: const Text('eCFR Regulatory Dashboard'),
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(80),
//               child: PopupMenuButton<Snapshot>(
//                 onSelected: (snapshot) {
//                   context.read<DashboardBloc>().add(SnapshotSelected(snapshot));
//                 },
//                 itemBuilder: (context) => publishedSnapshots.map((snapshot) {
//                   final date = snapshot.publishedAt ?? snapshot.createdAt;

//                   return PopupMenuItem<Snapshot>(
//                     value: snapshot,
//                     child: Text(date.toLocal().toString().split(' ').first),
//                   );
//                 }).toList(),
//                 child: Card(
//                   margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
//                   child: ListTile(
//                     leading: const Icon(Icons.storage),
//                     title: const Text('Selected snapshot'),
//                     subtitle: Text(
//                       state.snapshot?.publishedAt == null
//                           ? 'Publication date unavailable'
//                           : 'Published: ${state.snapshot!.publishedAt!.toLocal()}',
//                     ),
//                     trailing: const Icon(Icons.arrow_drop_down),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           body: ListView.builder(
//             padding: const EdgeInsets.all(24),
//             itemCount: state.agencies.length + 1,
//             itemBuilder: (context, index) {
//               if (index == 0) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   child: Text(
//                     'Agencies (${state.agencies.length})',
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
//                 );
//               }

//               final agency = state.agencies[index - 1];

//               final metric = state.metrics.firstWhere(
//                 (metric) => metric.agencyId == agency.id,
//               );

//               return ListTile(
//                 title: Text(agency.name),
//                 subtitle: Text(
//                   '${agency.shortName.isEmpty ? agency.slug : agency.shortName}'
//                   ' • ${metric.wordCount} words',
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:ecfr_app/dashboard/bloc/dashboard_bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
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
            appBar: AppBar(title: const Text('CFR Analytics')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Unable to load dashboard: ${state.error}'),
              ),
            ),
          );
        }

        final publishedSnapshots = state.snapshots
            .where((snapshot) => snapshot.status == SnapshotStatus.published)
            .toList();

        final metricsByAgency = {
          for (final metric in state.metrics) metric.agencyId: metric,
        };

        final integrityByAgency = {
          for (final item in state.integrity) item.agencyId: item,
        };

        final rankedAgencies = state.agencies.toList()
          ..sort((a, b) {
            final aWords = metricsByAgency[a.id]?.wordCount ?? 0;
            final bWords = metricsByAgency[b.id]?.wordCount ?? 0;
            return bWords.compareTo(aWords);
          });

        final totalAgencyWords = state.metrics.fold<int>(
          0,
          (total, metric) => total + metric.wordCount,
        );

        final maxWords = state.metrics.fold<int>(
          0,
          (max, metric) => metric.wordCount > max ? metric.wordCount : max,
        );

        return Scaffold(
          appBar: AppBar(
            title: const Text('Code of Federal Regulations'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(160),
              child: Column(
                children: [
                  PopupMenuButton<Snapshot>(
                    onSelected: (snapshot) {
                      context.read<DashboardBloc>().add(
                        SnapshotSelected(snapshot),
                      );
                    },
                    itemBuilder: (context) => publishedSnapshots.map((
                      snapshot,
                    ) {
                      final date =
                          snapshot.asOf ??
                          snapshot.publishedAt ??
                          snapshot.createdAt;

                      return PopupMenuItem<Snapshot>(
                        value: snapshot,
                        child: Text(date.toLocal().toString().split(' ').first),
                      );
                    }).toList(),
                    child: Card(
                      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: ListTile(
                        leading: const Icon(Icons.storage),
                        title: const Text('Selected snapshot'),
                        subtitle: Text(
                          state.snapshot == null
                              ? 'No snapshot selected'
                              : 'As of: ${state.snapshot!.asOf?.toLocal().toString().split(' ').first ?? 'Unknown'}'
                                    ' • Published: ${state.snapshot!.publishedAt?.toLocal().toString().split(' ').first ?? 'Unknown'}',
                        ),
                        trailing: const Icon(Icons.arrow_drop_down),
                      ),
                    ),
                  ),
                  Card(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: ListTile(
                      leading: const Icon(Icons.fingerprint),
                      title: const Text('Snapshot checksum'),
                      subtitle: SelectableText(
                        state.snapshot?.contentHash ?? 'Unavailable',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 800;

              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    'Regulatory overview',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 20),

                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _SummaryCard(
                        title: 'Agencies',
                        value: state.agencies.length.toString(),
                        description: 'Agencies represented in this snapshot',
                        width: wide ? 240 : 160,
                      ),
                      _SummaryCard(
                        title: 'Agency-attributed words',
                        value: _formatNumber(totalAgencyWords),
                        description: 'May include overlapping assignments',
                        width: wide ? 300 : 200,
                      ),
                      _SummaryCard(
                        title: 'Published snapshots',
                        value: publishedSnapshots.length.toString(),
                        description: 'Available historical snapshots',
                        width: wide ? 240 : 160,
                      ),
                    ],
                  ),

                  const SizedBox(height: 36),

                  Text(
                    'Agency word count',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Agencies ranked by the number of words assigned '
                    'to their regulations.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),

                  if (rankedAgencies.isEmpty)
                    const _EmptySection(
                      message: 'No agency metrics are available.',
                    )
                  else
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: rankedAgencies.take(10).map((agency) {
                            final words =
                                metricsByAgency[agency.id]?.wordCount ?? 0;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          agency.shortName.isEmpty
                                              ? agency.name
                                              : agency.shortName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        '${_formatNumber(words)} words',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelLarge,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(
                                    value: maxWords == 0 ? 0 : words / maxWords,
                                    minHeight: 8,
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                  const SizedBox(height: 36),

                  Text(
                    'Regulatory changes over time',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const _EmptySection(
                    message:
                        'Historical word-count trend will appear '
                        'when snapshot comparison data is available.',
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'Agency growth and reduction',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const _EmptySection(
                    message:
                        'Agency-level growth and reduction will appear '
                        'when historical agency metrics are available.',
                  ),

                  const SizedBox(height: 36),

                  Text(
                    'All agencies',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),

                  Card(
                    child: Column(
                      children: rankedAgencies.map((agency) {
                        final words =
                            metricsByAgency[agency.id]?.wordCount ?? 0;

                        final integrity = integrityByAgency[agency.id];

                        return ListTile(
                          title: Text(agency.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                agency.shortName.isEmpty
                                    ? agency.slug
                                    : agency.shortName,
                              ),
                              SelectableText(
                                'Checksum: ${integrity?.actualHash.isNotEmpty == true ? integrity!.actualHash : 'Unavailable'}',
                              ),
                            ],
                          ),
                          trailing: Text('${_formatNumber(words)} words'),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  static String _formatNumber(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    required this.description,
    required this.width,
  });

  final String title;
  final String value;
  final String description;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 12),
              Text(value, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(description, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptySection extends StatelessWidget {
  const _EmptySection({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
