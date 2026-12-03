import 'package:bloc/bloc.dart';
import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this.repository) : super(const DashboardState()) {
    on<DashboardRequested>(_onRequested);
  }

  final EcfrRepository repository;

  Future<void> _onRequested(
    DashboardRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState(status: DashboardStatus.loading));

    try {
      final snapshot = await repository.getCurrentSnapshot();

      final agencies = await repository.getAgencies(snapshotId: snapshot.id);

      final metrics = await Future.wait(
        agencies.map(
          (agency) => repository.getAgencyMetrics(
            agencyId: agency.id,
            snapshotId: snapshot.id,
          ),
        ),
      );

      emit(
        DashboardState(
          status: DashboardStatus.success,
          snapshot: snapshot,
          agencies: agencies,
          metrics: metrics,
        ),
      );
    } catch (error) {
      emit(
        DashboardState(
          status: DashboardStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }
}
