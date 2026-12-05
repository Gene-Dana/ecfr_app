import '../bloc/monthly_ingest_bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MonthlyIngestionPage extends StatelessWidget {
  const MonthlyIngestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MonthlyIngestionBloc, MonthlyIngestionState>(
      builder: (context, state) {
        if (state.status == MonthlyIngestionStatus.initial ||
            state.status == MonthlyIngestionStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == MonthlyIngestionStatus.failure &&
            state.jobs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Unable to load ingestion jobs: ${state.error}'),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Monthly ingestion',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh jobs',
                  onPressed: () => context.read<MonthlyIngestionBloc>().add(
                    const MonthlyJobsRequested(),
                  ),
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => _createJob(context),
              icon: const Icon(Icons.add),
              label: const Text('Create ingestion job'),
            ),
            if (state.error != null) ...[
              const SizedBox(height: 12),
              Text(
                state.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 20),
            if (state.jobs.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No monthly ingestion jobs available.'),
                ),
              )
            else
              ...state.jobs.map(
                (job) => _MonthlyJobCard(
                  job: job,
                  busy: state.status == MonthlyIngestionStatus.submitting,
                ),
              ),
          ],
        );
      },
    );
  }

  static Future<void> _createJob(BuildContext context) async {
    final now = DateTime.now();

    final start = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year, now.month),
      firstDate: DateTime(1936),
      lastDate: now,
      helpText: 'Select starting month',
    );

    if (start == null || !context.mounted) return;

    final end = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year, now.month),
      firstDate: start,
      lastDate: now,
      helpText: 'Select ending month',
    );

    if (end == null || !context.mounted) return;

    context.read<MonthlyIngestionBloc>().add(
      MonthlyJobCreated(
        startMonth: DateTime(start.year, start.month),
        endMonth: DateTime(end.year, end.month),
      ),
    );
  }
}

class _MonthlyJobCard extends StatelessWidget {
  const _MonthlyJobCard({required this.job, required this.busy});

  final MonthlyIngestionJob job;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final totalMonths =
        (job.monthEnd.year - job.monthStart.year) * 12 +
        job.monthEnd.month -
        job.monthStart.month +
        1;

    final progress = totalMonths > 0
        ? (job.completedMonths / totalMonths).clamp(0.0, 1.0)
        : 0.0;

    final bloc = context.read<MonthlyIngestionBloc>();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${_month(job.monthStart)} – ${_month(job.monthEnd)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(label: Text(job.status.toUpperCase())),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 8),
            Text(
              '${job.completedMonths} of $totalMonths months completed',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (job.currentAsOf != null) ...[
              const SizedBox(height: 8),
              Text('Current month: ${_month(job.currentAsOf!)}'),
            ],
            if (job.message.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(job.message),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                if (job.isRunning || job.isPending)
                  OutlinedButton(
                    onPressed: busy
                        ? null
                        : () => bloc.add(MonthlyJobPaused(job.id)),
                    child: const Text('Pause'),
                  ),
                if (job.isPaused || job.isFailed)
                  OutlinedButton(
                    onPressed: busy
                        ? null
                        : () => bloc.add(MonthlyJobResumed(job.id)),
                    child: const Text('Resume'),
                  ),
                if (!job.isCompleted && !job.isCancelled)
                  OutlinedButton(
                    onPressed: busy
                        ? null
                        : () async {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                title: const Text('Cancel ingestion job?'),
                                content: const Text(
                                  'The worker will stop processing this job. '
                                  'You can no longer resume a cancelled job.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(dialogContext, false),
                                    child: const Text('Keep running'),
                                  ),
                                  FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(dialogContext, true),
                                    child: const Text('Cancel job'),
                                  ),
                                ],
                              ),
                            );

                            if (confirmed == true && context.mounted) {
                              bloc.add(MonthlyJobCancelled(job.id));
                            }
                          },
                    child: const Text('Cancel'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _month(DateTime date) =>
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.year}';
}
