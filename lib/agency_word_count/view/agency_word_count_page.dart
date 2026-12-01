import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/agency_word_count_bloc.dart';
import '../bloc/agency_word_count_state.dart';

class AgencyWordCountPage extends StatelessWidget {
  const AgencyWordCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgencyWordCountBloc, AgencyWordCountState>(
      builder: (context, state) {
        if (state.status == AgencyWordCountStatus.loading ||
            state.status == AgencyWordCountStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == AgencyWordCountStatus.failure) {
          return _ErrorView(message: state.error ?? 'Unable to load metrics.');
        }
        if (state.entries.isEmpty) {
          return const Center(child: Text('No agency metrics available.'));
        }

        final maxWords = state.entries.first.metrics.wordCount;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Word count by agency',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Snapshot ${state.snapshot?.id ?? ''}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            ...state.entries.map((entry) {
              final words = entry.metrics.wordCount;
              final fraction = maxWords == 0 ? 0.0 : words / maxWords;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.agency.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: fraction),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 16,
                        runSpacing: 4,
                        children: [
                          Text('Words: ${_number(words)}'),
                          Text('Sections: ${_number(entry.metrics.sectionCount)}'),
                          Text('Changes: ${_number(entry.metrics.changeCount)}'),
                          Text('Coverage: ${(entry.metrics.coverage * 100).toStringAsFixed(1)}%'),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  static String _number(int value) =>
      value.toString().replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      );
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text('Unable to load word counts: $message'),
    ),
  );
}
