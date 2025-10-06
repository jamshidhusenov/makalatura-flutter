import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/use_cases/store_allocation_use_case.dart';

part 'store_allocation_event.dart';

part 'store_allocation_state.dart';

class StoreAllocationBloc
    extends Bloc<StoreAllocationEvent, StoreAllocationState> {
  final StoreAllocationUseCase storeAllocationUseCase;

  StoreAllocationBloc(this.storeAllocationUseCase)
    : super(StoreAllocationLoading()) {
    on<GetStoreAllocationsEvent>((event, emit) async {
      emit(StoreAllocationLoading());
      final request = await storeAllocationUseCase.getStoreAllocations();
      request.fold(
        (failure) {
          emit(StoreAllocationFailure(failure: failure));
        },
        (listAllocations) {
          emit(StoreAllocationSuccess(listStoreAllocations: listAllocations));
        },
      );
    });

    on<GetStoreItemEvent>((event, emit) async {
      emit(StoreAllocationLoading());
      final request = await storeAllocationUseCase.getStoreItem(event.itemId);
      request.fold(
        (failure) {
          emit(StoreAllocationFailure(failure: failure));
        },
        (storeItem) {
          if (storeItem.stockStorageInputAllocation?.first.status !=
              "success") {
            emit(StoreItemSuccess(storeItemModel: storeItem));
          } else {
            emit(BeforeCompleteStoreItemState());
          }
        },
      );
    });

    on<CompleteStoreItemEvent>((event, emit) async {
      emit(StoreAllocationLoading());
      final request = await storeAllocationUseCase.completeStoreItem(
        event.itemId,
      );
      request.fold(
        (failure) {
          emit(StoreAllocationFailure(failure: failure));
        },
        (done) {
          if (done) {
            emit(CompleteStoreItemState());
          }
        },
      );
    });

    on<CheckStorageItemEvent>((event, emit) async {
      final checkRequest = await storeAllocationUseCase.checkStoreItem(
        event.item,
      );
      await checkRequest.fold(
        (failure) async {
          emit(StoreAllocationFailure(failure: failure));
        },
        (done) async {
          if (done) {
            final itemRequest = await storeAllocationUseCase.getStoreItem(
              event.itemId,
            );
            await itemRequest.fold(
              (failure) async {
                emit(StoreAllocationFailure(failure: failure));
              },
              (storeItem) async {
                if (storeItem.stockStorageInputAllocation?.first.status !=
                    "success") {
                  emit(StoreItemSuccess(storeItemModel: storeItem));
                } else {
                  emit(BeforeCompleteStoreItemState());
                }
              },
            );
          }
        },
      );
    });
  }
}
