import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'agency_history_event.dart';
part 'agency_history_state.dart';

class AgencyHistoryBloc extends Bloc<AgencyHistoryEvent, AgencyHistoryState> {
  AgencyHistoryBloc(this.repository) : super(const AgencyHistoryState()) {
    on<AgencyHistoryStarted>(_onStarted);
    on<AgencyHistoryAgencySelected>(_onAgencySelected);
  }

  final EcfrRepository repository;

  Future<void> _onStarted(
    AgencyHistoryStarted event,
    Emitter<AgencyHistoryState> emit,
  ) async {
    emit(const AgencyHistoryState(status: AgencyHistoryStatus.loading));
    try {
      final snapshot = await repository.getCurrentSnapshot();
      final agencies = await _loadAgencies(snapshot.id);
      if (agencies.isEmpty) {
        emit(const AgencyHistoryState(status: AgencyHistoryStatus.success));
        return;
      }
      final firstAgency = agencies.first;
      final history = await repository.getAgencyHistory(
        agencyId: firstAgency.id,
      );
      emit(
        AgencyHistoryState(
          status: AgencyHistoryStatus.success,
          agencies: agencies,
          selectedAgencyId: firstAgency.id,
          history: history,
        ),
      );
    } catch (error) {
      emit(
        AgencyHistoryState(
          status: AgencyHistoryStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onAgencySelected(
    AgencyHistoryAgencySelected event,
    Emitter<AgencyHistoryState> emit,
  ) async {
    emit(
      AgencyHistoryState(
        status: AgencyHistoryStatus.loading,
        agencies: state.agencies,
        selectedAgencyId: event.agencyId,
      ),
    );
    try {
      final history = await repository.getAgencyHistory(
        agencyId: event.agencyId,
      );
      emit(
        AgencyHistoryState(
          status: AgencyHistoryStatus.success,
          agencies: state.agencies,
          selectedAgencyId: event.agencyId,
          history: history,
        ),
      );
    } catch (error) {
      emit(
        AgencyHistoryState(
          status: AgencyHistoryStatus.failure,
          agencies: state.agencies,
          selectedAgencyId: event.agencyId,
          error: error.toString(),
        ),
      );
    }
  }

  Future<List<Agency>> _loadAgencies(String snapshotId) async {
    const pageSize = 100;
    var offset = 0;
    final agencies = <Agency>[];
    while (true) {
      final page = await repository.getAgencies(
        snapshotId: snapshotId,
        limit: pageSize,
        offset: offset,
      );
      agencies.addAll(page);
      if (page.length < pageSize) return agencies;
      offset += pageSize;
    }
  }
}
