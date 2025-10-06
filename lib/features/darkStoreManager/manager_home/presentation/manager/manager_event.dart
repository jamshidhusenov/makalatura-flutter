part of 'manager_bloc.dart';

sealed class ManagerEvent extends Equatable {
  const ManagerEvent();
}

 class GetManagerData extends ManagerEvent{
  @override
  List<Object?> get props => [];
}


