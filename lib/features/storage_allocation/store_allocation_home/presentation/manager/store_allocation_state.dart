part of 'store_allocation_bloc.dart';

sealed class StoreAllocationState extends Equatable {}

final class HomeInitial extends StoreAllocationState {
  @override
  List<Object?> get props => [];
}

final class StoreAllocationLoading extends StoreAllocationState {
  @override
  List<Object?> get props => [];
}

final class CompleteStoreItemState extends StoreAllocationState {
  @override
  List<Object?> get props => [];
}

final class BeforeCompleteStoreItemState extends StoreAllocationState {
  @override
  List<Object?> get props => [];
}

final class StoreItemSuccess extends StoreAllocationState {
  final StoreItemModel storeItemModel; 

  StoreItemSuccess({required this.storeItemModel});
  @override
  List<Object?> get props => [storeItemModel];
}

final class StoreAllocationSuccess extends StoreAllocationState {
  final List<StoreAllocationModel> listStoreAllocations;

  StoreAllocationSuccess({required this.listStoreAllocations});

  @override
  List<Object?> get props => [listStoreAllocations];
}



final class StoreAllocationFailure extends StoreAllocationState {
  final Failure failure;

  StoreAllocationFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
