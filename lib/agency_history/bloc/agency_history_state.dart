part of 'agency_history_bloc.dart';

enum AgencyHistoryStatus { initial, loading, success, failure }

class AgencyHistoryState extends Equatable {
  const AgencyHistoryState({
    this.status = AgencyHistoryStatus.initial,
    this.agencies = const [],
    this.selectedAgencyId,
    this.history,
    this.error,
  });

  final AgencyHistoryStatus status;
  final List<Agency> agencies;
  final String? selectedAgencyId;
  final AgencyHistory? history;
  final String? error;

  @override
  List<Object?> get props => [
    status,
    agencies,
    selectedAgencyId,
    history,
    error,
  ];
}
