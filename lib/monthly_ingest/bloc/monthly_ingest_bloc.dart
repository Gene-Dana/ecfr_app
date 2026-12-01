import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'dart:async';

part 'monthly_ingest_event.dart';
part 'monthly_ingest_state.dart';

class MonthlyIngestionBloc
    extends Bloc<MonthlyIngestionEvent, MonthlyIngestionState> {
  MonthlyIngestionBloc({required EcfrRepository repository})
    : _repository = repository,
      super(const MonthlyIngestionState()) {
    on<MonthlyJobsRequested>(_onJobsRequested);
    on<MonthlyJobCreated>(_onJobCreated);
    on<MonthlyJobPaused>(_onJobPaused);
    on<MonthlyJobResumed>(_onJobResumed);
    on<MonthlyJobCancelled>(_onJobCancelled);
    on<MonthlyJobsRefreshed>(_onJobsRefreshed);
    _pollingTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => add(const MonthlyJobsRefreshed()),
    );
  }

  final EcfrRepository _repository;
  Timer? _pollingTimer;

  Future<void> _onJobsRequested(
    MonthlyJobsRequested event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    emit(
      state.copyWith(status: MonthlyIngestionStatus.loading, clearError: true),
    );

    try {
      final jobs = await _repository.getMonthlyJobs();
      emit(state.copyWith(status: MonthlyIngestionStatus.loaded, jobs: jobs));
    } catch (error) {
      emit(
        state.copyWith(
          status: MonthlyIngestionStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onJobCreated(
    MonthlyJobCreated event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    await _performAction(
      emit,
      () => _repository.createMonthlyJob(
        startMonth: event.startMonth,
        endMonth: event.endMonth,
      ),
    );
  }

  Future<void> _onJobPaused(
    MonthlyJobPaused event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    await _performAction(emit, () => _repository.pauseMonthlyJob(event.id));
  }

  Future<void> _onJobResumed(
    MonthlyJobResumed event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    await _performAction(emit, () => _repository.resumeMonthlyJob(event.id));
  }

  Future<void> _onJobCancelled(
    MonthlyJobCancelled event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    await _performAction(emit, () => _repository.cancelMonthlyJob(event.id));
  }

  Future<void> _performAction(
    Emitter<MonthlyIngestionState> emit,
    Future<MonthlyIngestionJob> Function() action,
  ) async {
    emit(
      state.copyWith(
        status: MonthlyIngestionStatus.submitting,
        clearError: true,
      ),
    );

    try {
      await action();
      final jobs = await _repository.getMonthlyJobs();

      emit(state.copyWith(status: MonthlyIngestionStatus.loaded, jobs: jobs));
    } catch (error) {
      emit(
        state.copyWith(
          status: MonthlyIngestionStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onJobsRefreshed(
    MonthlyJobsRefreshed event,
    Emitter<MonthlyIngestionState> emit,
  ) async {
    try {
      final jobs = await _repository.getMonthlyJobs();

      emit(
        state.copyWith(
          status: MonthlyIngestionStatus.loaded,
          jobs: jobs,
          clearError: true,
        ),
      );
    } catch (error) {
      emit(state.copyWith(error: error.toString()));
    }
  }

  @override
  Future<void> close() {
    _pollingTimer?.cancel();
    return super.close();
  }
}
