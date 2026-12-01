import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:equatable/equatable.dart';

enum AgencyWordCountStatus { initial, loading, success, failure }

class AgencyWordCountEntry extends Equatable {
  const AgencyWordCountEntry({
    required this.agency,
    required this.metrics,
  });

  final Agency agency;
  final AgencyMetrics metrics;

  @override
  List<Object?> get props => [agency, metrics];
}

class AgencyWordCountState extends Equatable {
  const AgencyWordCountState({
    this.status = AgencyWordCountStatus.initial,
    this.snapshot,
    this.entries = const [],
    this.error,
  });

  final AgencyWordCountStatus status;
  final Snapshot? snapshot;
  final List<AgencyWordCountEntry> entries;
  final String? error;

  @override
  List<Object?> get props => [status, snapshot, entries, error];
}
