part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

final class DashboardRequested extends DashboardEvent {
  const DashboardRequested();
}

final class SnapshotSelected extends DashboardEvent {
  const SnapshotSelected(this.snapshot);

  final Snapshot snapshot;

  @override
  List<Object?> get props => [snapshot];
}
