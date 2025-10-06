part of 'receiving_home_bloc.dart';

sealed class ReceivingHomeEvent extends Equatable {
  const ReceivingHomeEvent();
}

 class ReceivingWaitEvent extends ReceivingHomeEvent{
  @override
  List<Object?> get props => [];
}

class ReceivingFullEvent extends ReceivingHomeEvent{
  @override
  List<Object?> get props => [];
}

