part of 'monthly_ingest_bloc.dart';

enum MonthlyIngestionStatus { initial, loading, loaded, submitting, failure }

class MonthlyIngestionState extends Equatable {
  const MonthlyIngestionState({
    this.status = MonthlyIngestionStatus.initial,
    this.jobs = const [],
    this.error,
  });

  final MonthlyIngestionStatus status;
  final List<MonthlyIngestionJob> jobs;
  final String? error;

  MonthlyIngestionState copyWith({
    MonthlyIngestionStatus? status,
    List<MonthlyIngestionJob>? jobs,
    String? error,
    bool clearError = false,
  }) {
    return MonthlyIngestionState(
      status: status ?? this.status,
      jobs: jobs ?? this.jobs,
      error: clearError ? null : error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, jobs, error];
}
