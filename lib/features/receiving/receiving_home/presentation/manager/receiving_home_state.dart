part of 'receiving_home_bloc.dart';

sealed class ReceivingHomeState extends Equatable {}

final class ReceivingHomeInitial extends ReceivingHomeState {
  @override
  List<Object?> get props => [];
}

final class ReceivingWaitLoading extends ReceivingHomeState {
  @override
  List<Object?> get props => [];
}

final class ReceivingWaitSuccess extends ReceivingHomeState {
  final List<ReceivingModel> receivingPurchases;
  final bool isWait;

  ReceivingWaitSuccess({required this.isWait , required this.receivingPurchases, });

  @override
  List<Object?> get props => [receivingPurchases];
}

final class ReceivingWaitFailure extends ReceivingHomeState {
  final Failure failure;

  ReceivingWaitFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
