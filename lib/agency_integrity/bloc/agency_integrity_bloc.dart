import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'agency_integrity_event.dart';
import 'agency_integrity_state.dart';

class AgencyIntegrityBloc
    extends Bloc<AgencyIntegrityEvent, AgencyIntegrityState> {
  AgencyIntegrityBloc(this.repository)
    : super(const AgencyIntegrityState()) {
    on<AgencyIntegrityStarted>(_onStarted);
    on<AgencyIntegrityAgencySelected>(_onAgencySelected);
  }

  final EcfrRepository repository;

  Future<void> _onStarted(
    AgencyIntegrityStarted event,
    Emitter<AgencyIntegrityState> emit,
  ) async {
    emit(const AgencyIntegrityState(status: AgencyIntegrityStatus.loading));
    try {
      final snapshot = await repository.getCurrentSnapshot();
      final agencies = await _loadAgencies(snapshot.id);
      if (agencies.isEmpty) {
        emit(
          AgencyIntegrityState(
            status: AgencyIntegrityStatus.success,
            agencies: agencies,
            snapshotId: snapshot.id,
          ),
        );
        return;
      }
      final firstAgency = agencies.first;
      final integrity = await repository.getAgencyIntegrity(
        agencyId: firstAgency.id,
        snapshotId: snapshot.id,
      );
      emit(
        AgencyIntegrityState(
          status: AgencyIntegrityStatus.success,
          agencies: agencies,
          snapshotId: snapshot.id,
          selectedAgencyId: firstAgency.id,
          integrity: integrity,
        ),
      );
    } catch (error) {
      emit(
        AgencyIntegrityState(
          status: AgencyIntegrityStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onAgencySelected(
    AgencyIntegrityAgencySelected event,
    Emitter<AgencyIntegrityState> emit,
  ) async {
    final snapshotId = state.snapshotId;
    if (snapshotId == null) return;

    emit(
      AgencyIntegrityState(
        status: AgencyIntegrityStatus.loading,
        agencies: state.agencies,
        snapshotId: snapshotId,
        selectedAgencyId: event.agencyId,
      ),
    );
    try {
      final integrity = await repository.getAgencyIntegrity(
        agencyId: event.agencyId,
        snapshotId: snapshotId,
      );
      emit(
        AgencyIntegrityState(
          status: AgencyIntegrityStatus.success,
          agencies: state.agencies,
          snapshotId: snapshotId,
          selectedAgencyId: event.agencyId,
          integrity: integrity,
        ),
      );
    } catch (error) {
      emit(
        AgencyIntegrityState(
          status: AgencyIntegrityStatus.failure,
          agencies: state.agencies,
          snapshotId: snapshotId,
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
