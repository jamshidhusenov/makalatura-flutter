part of 'manager_bloc.dart';

sealed class ManagerState extends Equatable {}

final class ManagerLoadingState extends ManagerState {
  @override
  List<Object?> get props => [];
}

final class ManagerDataSuccessState extends ManagerState {
  final StoreManagerData storeManagerData;

  ManagerDataSuccessState({required this.storeManagerData});

  @override
  List<Object?> get props => [storeManagerData];
}

final class ManagerDataFailure extends ManagerState {
  final Failure failure;

  ManagerDataFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
