part of 'receiving_purchase_bloc.dart';

sealed class ReceivingPurchaseState extends Equatable {}
///
final class CompletedReceivingPurchase extends ReceivingPurchaseState {
  @override
  List<Object?> get props => [];
}

final class ReceivingPurchasesInitial extends ReceivingPurchaseState {
  @override
  List<Object?> get props => [];
}

final class ReceivingPurchasesLoadingState extends ReceivingPurchaseState {
  @override
  List<Object?> get props => [];
}

final class CancelReceivingPurchasesState extends ReceivingPurchaseState {
  @override
  List<Object?> get props => [];
}

final class AllReceivingPurchasesState extends ReceivingPurchaseState {
  final ReceivingItemsModel receivingItems;

  AllReceivingPurchasesState({required this.receivingItems});

  @override
  List<Object?> get props => [receivingItems];
}

final class AddedReceivingPurchaseState extends ReceivingPurchaseState {
  final List<ReceivingItem> listReceivingItem;

  AddedReceivingPurchaseState({required this.listReceivingItem});

  @override
  List<Object?> get props => [listReceivingItem];
}

final class ReceivingPurchaseFailure extends ReceivingPurchaseState {
  final Failure failure;

  ReceivingPurchaseFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
