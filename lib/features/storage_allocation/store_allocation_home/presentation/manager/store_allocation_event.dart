part of 'store_allocation_bloc.dart';

sealed class StoreAllocationEvent extends Equatable {
  const StoreAllocationEvent();
}

class GetStoreAllocationsEvent extends StoreAllocationEvent {
  @override
  List<Object?> get props => [];
}

class GetStoreItemEvent extends StoreAllocationEvent {
  final String itemId;

  const GetStoreItemEvent({required this.itemId});

  @override
  List<Object?> get props => [itemId];
}

class CompleteStoreItemEvent extends StoreAllocationEvent {
  final String itemId;

  const CompleteStoreItemEvent({required this.itemId});

  @override
  List<Object?> get props => [itemId];
}

class CheckStorageItemEvent extends StoreAllocationEvent {
  final StockStorageInputAllocation item;
  final String itemId;

  const CheckStorageItemEvent({required this.item, required this.itemId});

  @override
  List<Object?> get props => throw UnimplementedError();
}
