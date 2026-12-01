part of 'monthly_ingest_bloc.dart';

sealed class MonthlyIngestionEvent extends Equatable {
  const MonthlyIngestionEvent();

  @override
  List<Object?> get props => [];
}

final class MonthlyJobsRequested extends MonthlyIngestionEvent {
  const MonthlyJobsRequested();
}

final class MonthlyJobCreated extends MonthlyIngestionEvent {
  const MonthlyJobCreated({required this.startMonth, required this.endMonth});

  final DateTime startMonth;
  final DateTime endMonth;

  @override
  List<Object?> get props => [startMonth, endMonth];
}

final class MonthlyJobPaused extends MonthlyIngestionEvent {
  const MonthlyJobPaused(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class MonthlyJobResumed extends MonthlyIngestionEvent {
  const MonthlyJobResumed(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class MonthlyJobCancelled extends MonthlyIngestionEvent {
  const MonthlyJobCancelled(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class MonthlyJobsRefreshed extends MonthlyIngestionEvent {
  const MonthlyJobsRefreshed();
}
