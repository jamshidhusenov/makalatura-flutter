part of 'rs_allocation_bloc.dart';

sealed class RsAllocationEvent extends Equatable {
  const RsAllocationEvent();
}

class GetRsAllocationsEvent extends RsAllocationEvent {
  @override
  List<Object?> get props => [];
}

class GetRsItemEvent extends RsAllocationEvent {
  final String itemId;

  const GetRsItemEvent({required this.itemId});

  @override
  List<Object?> get props => [itemId];
}

class GetBarcodeEvent extends RsAllocationEvent {
  final String uniqueCode;
  final int lotNumber;
  final int productId;

  const GetBarcodeEvent(
      {required this.uniqueCode,
      required this.lotNumber,
      required this.productId});

  @override
  List<Object?> get props => [uniqueCode];
}

class PostRsItemEvent extends RsAllocationEvent {
  final ReceivingItem receivingItem;

  const PostRsItemEvent({required this.receivingItem});

  @override
  List<Object?> get props => [];
}

class CompleteRsItemEvent extends RsAllocationEvent {
  @override
  List<Object?> get props => [];
}

// class CheckRsItemEvent extends RsAllocationEvent {
//   final StockRsAllocation item;
//   final String itemId;

//   const CheckRsItemEvent({required this.item, required this.itemId});

//   @override
//   List<Object?> get props => throw UnimplementedError();
// }
