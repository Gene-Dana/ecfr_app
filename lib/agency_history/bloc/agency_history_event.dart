part of 'agency_history_bloc.dart';

sealed class AgencyHistoryEvent extends Equatable {
  const AgencyHistoryEvent();

  @override
  List<Object?> get props => [];
}

final class AgencyHistoryStarted extends AgencyHistoryEvent {
  const AgencyHistoryStarted();
}

final class AgencyHistoryAgencySelected extends AgencyHistoryEvent {
  const AgencyHistoryAgencySelected(this.agencyId);

  final String agencyId;

  @override
  List<Object?> get props => [agencyId];
}
