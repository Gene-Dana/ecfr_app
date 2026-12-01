import 'dart:math' as math;

import 'package:ecfr_app/agency_history/agency_history.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AgencyHistoryPage extends StatelessWidget {
  const AgencyHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgencyHistoryBloc, AgencyHistoryState>(
      builder: (context, state) {
        if (state.status == AgencyHistoryStatus.initial ||
            state.status == AgencyHistoryStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == AgencyHistoryStatus.failure) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Unable to load agency history: ${state.error}'),
            ),
          );
        }
        if (state.agencies.isEmpty) {
          return const Center(child: Text('No agencies available.'));
        }

        final points = state.history?.points ?? const [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Historical changes',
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
                      child: Text(agency.name, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (id) {
                if (id != null) {
                  context.read<AgencyHistoryBloc>().add(
                    AgencyHistoryAgencySelected(id),
                  );
                }
              },
            ),
            const SizedBox(height: 20),
            if (points.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'No historical snapshots are available for this agency.',
                  ),
                ),
              )
            else ...[
              Text(
                'Word count over time',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: CustomPaint(
                  painter: _HistoryChartPainter(
                    values: points
                        .map((point) => point.wordCount.toDouble())
                        .toList(),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
              const SizedBox(height: 16),
              ...points.reversed.map(
                (point) => Card(
                  child: ListTile(
                    title: Text(_date(point.date)),
                    subtitle: Text(
                      '${_number(point.wordCount)} words · ${_number(point.sectionCount)} sections',
                    ),
                    trailing: Text(
                      point.snapshotId.length > 8
                          ? point.snapshotId.substring(0, 8)
                          : point.snapshotId,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  static String _date(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static String _number(int value) => value.toString().replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (match) => '${match[1]},',
  );
}

class _HistoryChartPainter extends CustomPainter {
  const _HistoryChartPainter({required this.values});

  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    final axis = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1;
    final line = Paint()
      ..color = Colors.indigo
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const left = 12.0;
    const right = 12.0;
    const top = 16.0;
    const bottom = 16.0;
    final chartWidth = size.width - left - right;
    final chartHeight = size.height - top - bottom;

    canvas.drawLine(
      Offset(left, size.height - bottom),
      Offset(size.width - right, size.height - bottom),
      axis,
    );

    if (values.isEmpty) return;
    if (values.length == 1) {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        5,
        line..style = PaintingStyle.fill,
      );
      return;
    }

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);
    final range = math.max(maxValue - minValue, 1);
    final path = Path();

    for (var i = 0; i < values.length; i++) {
      final x = left + chartWidth * i / (values.length - 1);
      final y = top + chartHeight * (1 - (values[i] - minValue) / range);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, line);
  }

  @override
  bool shouldRepaint(covariant _HistoryChartPainter oldDelegate) =>
      oldDelegate.values != values;
}
