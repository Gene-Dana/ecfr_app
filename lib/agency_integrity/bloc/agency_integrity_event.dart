import 'package:equatable/equatable.dart';

sealed class AgencyIntegrityEvent extends Equatable {
  const AgencyIntegrityEvent();

  @override
  List<Object?> get props => [];
}

final class AgencyIntegrityStarted extends AgencyIntegrityEvent {
  const AgencyIntegrityStarted();
}

final class AgencyIntegrityAgencySelected extends AgencyIntegrityEvent {
  const AgencyIntegrityAgencySelected(this.agencyId);

  final String agencyId;

  @override
  List<Object?> get props => [agencyId];
}
