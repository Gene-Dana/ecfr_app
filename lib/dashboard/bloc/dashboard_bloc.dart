import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this.repository) : super(const DashboardState()) {
    on<DashboardRequested>(_onRequested);
    on<SnapshotSelected>(_onSnapshotSelected);
  }

  final EcfrRepository repository;

  Future<void> _onRequested(
    DashboardRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState(status: DashboardStatus.loading));

    try {
      final snapshot = await repository.getCurrentSnapshot();
      final snapshots = await repository.getSnapshots();
      developer.log(
        'Snapshots: ${snapshots.map((s) => '${s.status.name} | ${s.publishedAt}').join('\n')}',
      );

      await _loadSnapshotData(snapshot, snapshots, emit);
    } catch (error) {
      emit(
        DashboardState(
          status: DashboardStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onSnapshotSelected(
    SnapshotSelected event,
    Emitter<DashboardState> emit,
  ) async {
    await _loadSnapshotData(event.snapshot, state.snapshots, emit);
  }

  Future<void> _loadSnapshotData(
    Snapshot snapshot,
    List<Snapshot> snapshots,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      DashboardState(
        status: DashboardStatus.loading,
        snapshot: snapshot,
        snapshots: snapshots,
      ),
    );

    try {
      final agencies = await repository.getAgencies(snapshotId: snapshot.id);

      final metrics = await Future.wait(
        agencies.map(
          (agency) => repository.getAgencyMetrics(
            agencyId: agency.id,
            snapshotId: snapshot.id,
          ),
        ),
      );

      final integrity = await Future.wait(
        agencies.map((agency) async {
          try {
            return await repository.getAgencyIntegrity(
              agencyId: agency.id,
              snapshotId: snapshot.id,
            );
          } catch (_) {
            return null;
          }
        }),
      );

      final availableIntegrity = integrity
          .whereType<AgencyIntegrity>()
          .toList();

      final history = await Future.wait(
        agencies.map(
          (agency) => repository.getAgencyHistory(agencyId: agency.id),
        ),
      );
      developer.log(
        'History: ${history.map((h) => '${h.agencyId}: ${h.points.length} points').join('\n')}',
      );
      emit(
        DashboardState(
          status: DashboardStatus.success,
          snapshot: snapshot,
          snapshots: snapshots,
          agencies: agencies,
          metrics: metrics,
          integrity: availableIntegrity,
          history: history,
        ),
      );
    } catch (error) {
      emit(
        DashboardState(
          status: DashboardStatus.failure,
          snapshot: snapshot,
          snapshots: snapshots,
          error: error.toString(),
        ),
      );
    }
  }
}
