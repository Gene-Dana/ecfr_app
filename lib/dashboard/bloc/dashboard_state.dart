part of 'dashboard_bloc.dart';

enum DashboardStatus { initial, loading, success, failure }

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.snapshot,
    this.snapshots = const [],
    this.agencies = const [],
    this.error,
    this.metrics = const [],
    this.integrity = const [],
    this.history = const [],
  });

  final DashboardStatus status;
  final Snapshot? snapshot;
  final List<Snapshot> snapshots;
  final List<Agency> agencies;
  final List<AgencyMetrics> metrics;
  final List<AgencyIntegrity> integrity;
  final List<AgencyHistory> history;
  final String? error;

  @override
  List<Object?> get props => [
    status,
    snapshot,
    snapshots,
    agencies,
    metrics,
    integrity,
    history,
    error,
  ];
}
