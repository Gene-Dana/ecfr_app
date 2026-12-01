import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'agency_word_count_event.dart';
import 'agency_word_count_state.dart';

class AgencyWordCountBloc
    extends Bloc<AgencyWordCountEvent, AgencyWordCountState> {
  AgencyWordCountBloc(this.repository)
    : super(const AgencyWordCountState()) {
    on<AgencyWordCountRequested>(_onRequested);
  }

  final EcfrRepository repository;

  Future<void> _onRequested(
    AgencyWordCountRequested event,
    Emitter<AgencyWordCountState> emit,
  ) async {
    emit(const AgencyWordCountState(status: AgencyWordCountStatus.loading));

    try {
      final snapshot = await repository.getCurrentSnapshot();

      const pageSize = 100;
      var offset = 0;
      final agencies = <Agency>[];

      while (true) {
        final page = await repository.getAgencies(
          snapshotId: snapshot.id,
          limit: pageSize,
          offset: offset,
        );
        agencies.addAll(page);
        if (page.length < pageSize) break;
        offset += pageSize;
      }

      final entries = <AgencyWordCountEntry>[];
      const batchSize = 10;

      for (var i = 0; i < agencies.length; i += batchSize) {
        final batch = agencies.skip(i).take(batchSize);
        final results = await Future.wait(
          batch.map((agency) async {
            final metrics = await repository.getAgencyMetrics(
              agencyId: agency.id,
              snapshotId: snapshot.id,
            );
            return AgencyWordCountEntry(agency: agency, metrics: metrics);
          }),
        );
        entries.addAll(results);
      }

      entries.sort(
        (a, b) => b.metrics.wordCount.compareTo(a.metrics.wordCount),
      );

      emit(
        AgencyWordCountState(
          status: AgencyWordCountStatus.success,
          snapshot: snapshot,
          entries: entries,
        ),
      );
    } catch (error) {
      emit(
        AgencyWordCountState(
          status: AgencyWordCountStatus.failure,
          error: error.toString(),
        ),
      );
    }
  }
}
