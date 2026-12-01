import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/agency_integrity_bloc.dart';
import '../bloc/agency_integrity_event.dart';
import '../bloc/agency_integrity_state.dart';

class AgencyIntegrityPage extends StatelessWidget {
  const AgencyIntegrityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgencyIntegrityBloc, AgencyIntegrityState>(
      builder: (context, state) {
        if (state.status == AgencyIntegrityStatus.initial ||
            state.status == AgencyIntegrityStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == AgencyIntegrityStatus.failure) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Unable to validate agency integrity: ${state.error}'),
            ),
          );
        }
        if (state.agencies.isEmpty) {
          return const Center(child: Text('No agencies available.'));
        }

        final integrity = state.integrity;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Agency integrity',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: state.selectedAgencyId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Agency',
                border: OutlineInputBorder(),
              ),
              items: state.agencies
                  .map(
                    (agency) => DropdownMenuItem(
                      value: agency.id,
                      child: Text(
                        agency.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (id) {
                if (id != null) {
                  context.read<AgencyIntegrityBloc>().add(
                    AgencyIntegrityAgencySelected(id),
                  );
                }
              },
            ),
            const SizedBox(height: 20),
            if (integrity == null)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No integrity result is available.'),
                ),
              )
            else ...[
              Card(
                child: ListTile(
                  leading: Icon(
                    integrity.valid ? Icons.verified : Icons.error_outline,
                    color: integrity.valid ? Colors.green : Colors.red,
                  ),
                  title: Text(
                    integrity.valid ? 'Integrity verified' : 'Integrity mismatch',
                  ),
                  subtitle: Text(
                    integrity.valid
                        ? 'The agency checksum matches.'
                        : 'The agency checksum does not match.',
                  ),
                ),
              ),
              _HashCard(
                title: 'Expected checksum',
                value: integrity.expectedHash,
              ),
              _HashCard(
                title: 'Actual checksum',
                value: integrity.actualHash,
              ),
              if (integrity.details.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Validation details',
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(integrity.details),
                      ],
                    ),
                  ),
                ),
            ],
          ],
        );
      },
    );
  }
}

class _HashCard extends StatelessWidget {
  const _HashCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title,
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                IconButton(
                  tooltip: 'Copy checksum',
                  onPressed: value.isEmpty
                      ? null
                      : () => Clipboard.setData(ClipboardData(text: value)),
                  icon: const Icon(Icons.copy),
                ),
              ],
            ),
            SelectableText(
              value.isEmpty ? 'Not provided' : value,
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }
}
