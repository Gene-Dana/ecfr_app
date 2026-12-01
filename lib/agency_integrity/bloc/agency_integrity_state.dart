import 'package:ecfr_repository/ecfr_repository.dart';
import 'package:equatable/equatable.dart';

enum AgencyIntegrityStatus { initial, loading, success, failure }

class AgencyIntegrityState extends Equatable {
  const AgencyIntegrityState({
    this.status = AgencyIntegrityStatus.initial,
    this.agencies = const [],
    this.snapshotId,
    this.selectedAgencyId,
    this.integrity,
    this.error,
  });

  final AgencyIntegrityStatus status;
  final List<Agency> agencies;
  final String? snapshotId;
  final String? selectedAgencyId;
  final AgencyIntegrity? integrity;
  final String? error;

  @override
  List<Object?> get props => [
    status,
    agencies,
    snapshotId,
    selectedAgencyId,
    integrity,
    error,
  ];
}
