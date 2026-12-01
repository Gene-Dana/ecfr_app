part of 'dashboard_bloc.dart';

enum DashboardStatus { initial, loading, success, failure }

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.snapshot,
    this.agencies = const [],
    this.error,
  });
  final DashboardStatus status;
  final Snapshot? snapshot;
  final List<Agency> agencies;
  final String? error;
  @override
  List<Object?> get props => [status, snapshot, agencies, error];
}
