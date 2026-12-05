import 'package:ecfr_app/dashboard/bloc/dashboard_bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';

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

        final isMobile = MediaQuery.sizeOf(context).width < 768;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Code of Federal Regulations'),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(isMobile ? 130 : 190),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 8 : 16,
                  0,
                  isMobile ? 8 : 16,
                  isMobile ? 6 : 12,
                ),
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 8 : 16,
                      vertical: isMobile ? 2 : 8,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<Snapshot>(
                          initialValue: state.snapshot,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'Regulatory snapshot',
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: isMobile ? 4 : 12,
                            ),
                            border: InputBorder.none,
                            prefixIcon: const Icon(Icons.storage),
                          ),
                          selectedItemBuilder: (context) {
                            return publishedSnapshots.map((snapshot) {
                              final date =
                                  snapshot.asOf ??
                                  snapshot.publishedAt ??
                                  snapshot.createdAt;

                              return Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '${snapshot.asOf == null ? 'Published' : 'As of'} '
                                  '${date.toString().split(' ').first}',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }).toList();
                          },
                          items: publishedSnapshots.map((snapshot) {
                            final asOf =
                                snapshot.asOf?.toString().split(' ').first ??
                                'Unknown';

                            final published =
                                snapshot.publishedAt
                                    ?.toLocal()
                                    .toString()
                                    .split(' ')
                                    .first ??
                                'Unknown';

                            return DropdownMenuItem<Snapshot>(
                              value: snapshot,
                              child: Text(
                                'As of $asOf  •  Published $published',
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                          onChanged: (snapshot) {
                            if (snapshot != null) {
                              context.read<DashboardBloc>().add(
                                SnapshotSelected(snapshot),
                              );
                            }
                          },
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 8 : 12,
                            vertical: isMobile ? 4 : 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Snapshot integrity · SHA-256',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const SizedBox(height: 4),
                              SelectableText(
                                state.snapshot?.contentHash.isNotEmpty == true
                                    ? state.snapshot!.contentHash
                                    : 'Unavailable',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(fontFamily: 'monospace'),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Records: ${_formatNumber(state.snapshot?.recordCount ?? 0)}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          body: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 800;

              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  if (state.snapshot != null)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 800;
                        final spacing = 16.0;
                        final cardWidth = wide
                            ? (constraints.maxWidth - spacing * 2) / 3
                            : constraints.maxWidth;

                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: [
                            _SummaryCard(
                              title: 'Agencies',
                              value: state.agencies.length.toString(),
                              description:
                                  'Agencies represented in this snapshot',
                              width: cardWidth,
                            ),
                            _SummaryCard(
                              title: 'Agency-attributed words',
                              value: _formatNumber(totalAgencyWords),
                              description:
                                  'May include overlapping assignments',
                              width: cardWidth,
                            ),
                            _SummaryCard(
                              title: 'Published snapshots',
                              value: publishedSnapshots.length.toString(),
                              description: 'Available historical snapshots',
                              width: cardWidth,
                            ),
                          ],
                        );
                      },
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

                  _HistoricalCharts(
                    history: state.history,
                    agencies: rankedAgencies,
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
                                integrity?.actualHash.isNotEmpty == true
                                    ? 'SHA-256: ${integrity!.actualHash}'
                                    : 'SHA-256: Unavailable',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(fontFamily: 'monospace'),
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

class _HistoricalCharts extends StatefulWidget {
  const _HistoricalCharts({required this.history, required this.agencies});

  final List<AgencyHistory> history;
  final List<Agency> agencies;

  @override
  State<_HistoricalCharts> createState() => _HistoricalChartsState();
}

class _HistoricalChartsState extends State<_HistoricalCharts> {
  String? _selectedAgencyId;

  @override
  void initState() {
    super.initState();
    _selectedAgencyId = widget.agencies.isEmpty
        ? null
        : widget.agencies.first.id;
  }

  @override
  void didUpdateWidget(covariant _HistoricalCharts oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!widget.agencies.any((a) => a.id == _selectedAgencyId)) {
      _selectedAgencyId = widget.agencies.isEmpty
          ? null
          : widget.agencies.first.id;
    }
  }

  String _formatNumber(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    final totals = <String, int>{};
    final dates = <String, DateTime>{};

    for (final agencyHistory in widget.history) {
      for (final point in agencyHistory.points) {
        totals.update(
          point.snapshotId,
          (value) => value + point.wordCount,
          ifAbsent: () => point.wordCount,
        );

        dates[point.snapshotId] = point.date;
      }
    }

    final totalPoints =
        totals.entries
            .map(
              (entry) =>
                  _HistoryValue(date: dates[entry.key]!, value: entry.value),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));

    final agencyHistory =
        widget.history
            .where((history) => history.agencyId == _selectedAgencyId)
            .expand((history) => history.points)
            .map(
              (point) =>
                  _HistoryValue(date: point.date, value: point.wordCount),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));

    final changes = <_AgencyChange>[];

    for (final agency in widget.agencies) {
      final points =
          widget.history
              .where((history) => history.agencyId == agency.id)
              .expand((history) => history.points)
              .toList()
            ..sort((a, b) => a.date.compareTo(b.date));

      if (points.length < 2) continue;

      final previous = points[points.length - 2];
      final current = points.last;

      changes.add(
        _AgencyChange(
          agency: agency,
          previousWords: previous.wordCount,
          currentWords: current.wordCount,
          previousDate: previous.date,
          currentDate: current.date,
        ),
      );
    }

    final increases = changes.where((change) => change.difference > 0).toList()
      ..sort((a, b) => b.difference.compareTo(a.difference));

    final decreases = changes.where((change) => change.difference < 0).toList()
      ..sort((a, b) => a.difference.compareTo(b.difference));

    final selectedAgency = widget.agencies
        .where((agency) => agency.id == _selectedAgencyId)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Historical trends',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Regulatory word counts across published historical snapshots.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),

        _HistoryChart(
          title: 'Total agency-attributed words',
          points: totalPoints,
          formatNumber: _formatNumber,
        ),

        const SizedBox(height: 24),
        Text(
          'Agency historical comparison',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),

        DropdownButtonFormField<String>(
          initialValue: _selectedAgencyId,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Select agency',
            border: OutlineInputBorder(),
          ),
          items: widget.agencies.map((agency) {
            return DropdownMenuItem<String>(
              value: agency.id,
              child: Text(
                agency.shortName.isEmpty ? agency.name : agency.shortName,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedAgencyId = value;
            });
          },
        ),

        const SizedBox(height: 16),

        _HistoryChart(
          title: selectedAgency == null
              ? 'Agency word count'
              : '${selectedAgency.shortName.isEmpty ? selectedAgency.name : selectedAgency.shortName} word count',
          points: agencyHistory,
          formatNumber: _formatNumber,
        ),
        const SizedBox(height: 16),
        Text(
          'Agency growth and reduction',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Changes between each agency’s two most recent historical snapshots.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),

        _AgencyChangeCard(
          title: 'Largest increases',
          changes: increases.take(5).toList(),
          formatNumber: _formatNumber,
          positive: true,
        ),

        const SizedBox(height: 16),

        _AgencyChangeCard(
          title: 'Largest reductions',
          changes: decreases.take(5).toList(),
          formatNumber: _formatNumber,
          positive: false,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _HistoryValue {
  const _HistoryValue({required this.date, required this.value});

  final DateTime date;
  final int value;
}

class _HistoryChart extends StatelessWidget {
  const _HistoryChart({
    required this.title,
    required this.points,
    required this.formatNumber,
  });

  final String title;
  final List<_HistoryValue> points;
  final String Function(int) formatNumber;

  String _formatDate(DateTime date) {
    return date.toString().split(' ').first;
  }

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              const _EmptySection(
                message: 'No historical data is available yet.',
              ),
            ],
          ),
        ),
      );
    }

    final maxValue = points
        .map((point) => point.value)
        .reduce((a, b) => a > b ? a : b);

    final maxY = maxValue == 0 ? 1.0 : maxValue * 1.1;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 24),
            SizedBox(
              height: 260,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: points.length > 1 ? (points.length - 1).toDouble() : 1,
                  minY: 0,
                  maxY: maxY,
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 65,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            formatNumber(value.toInt()),
                            style: Theme.of(context).textTheme.labelSmall,
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        interval: points.length > 8
                            ? (points.length / 6).ceilToDouble()
                            : 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();

                          if (index < 0 ||
                              index >= points.length ||
                              (value - index).abs() > 0.01) {
                            return const SizedBox.shrink();
                          }

                          final date = points[index].date;

                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              '${date.month}/${date.day}/${date.year % 100}',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        for (var i = 0; i < points.length; i++)
                          FlSpot(i.toDouble(), points[i].value.toDouble()),
                      ],
                      isCurved: true,
                      barWidth: 3,
                      color: Theme.of(context).colorScheme.primary,
                      dotData: FlDotData(show: points.length <= 20),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${points.length} historical snapshots',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _AgencyChange {
  const _AgencyChange({
    required this.agency,
    required this.previousWords,
    required this.currentWords,
    required this.previousDate,
    required this.currentDate,
  });

  final Agency agency;
  final int previousWords;
  final int currentWords;
  final DateTime previousDate;
  final DateTime currentDate;

  int get difference => currentWords - previousWords;

  double? get percentageChange {
    if (previousWords <= 0) return null;

    return (difference / previousWords) * 100;
  }
}

class _AgencyChangeCard extends StatelessWidget {
  const _AgencyChangeCard({
    required this.title,
    required this.changes,
    required this.formatNumber,
    required this.positive,
  });

  final String title;
  final List<_AgencyChange> changes;
  final String Function(int) formatNumber;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            if (changes.isEmpty)
              const Text('No changes available yet.')
            else
              ...changes.map((change) {
                final name = change.agency.shortName.isEmpty
                    ? change.agency.name
                    : change.agency.shortName;

                final percentage = change.percentageChange;

                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(name),
                  subtitle: Text(
                    '${change.previousDate.toString().split(' ').first}'
                    ' → ${change.currentDate.toString().split(' ').first}',
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${change.difference > 0 ? '+' : ''}'
                        '${formatNumber(change.difference)} words',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: positive ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${change.previousWords == 0 ? 'Newly recorded' : 'Word-count change'}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
