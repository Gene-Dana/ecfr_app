import 'package:equatable/equatable.dart';

sealed class AgencyWordCountEvent extends Equatable {
  const AgencyWordCountEvent();

  @override
  List<Object?> get props => [];
}

final class AgencyWordCountRequested extends AgencyWordCountEvent {
  const AgencyWordCountRequested();
}
