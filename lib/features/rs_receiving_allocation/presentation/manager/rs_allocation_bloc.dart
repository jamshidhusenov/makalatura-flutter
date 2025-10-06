import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/constants/colors.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_receiving_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/use_cases/rs_allocation_use_case.dart';

part 'rs_allocation_event.dart';

part 'rs_allocation_state.dart';

class RsAllocationBloc extends Bloc<RsAllocationEvent, RsAllocationState> {
  final RsAllocationUseCase rsAllocationUseCase;
  final String? rsId;

  RsAllocationBloc({required this.rsAllocationUseCase, this.rsId})
    : super(RsAllocationLoading()) {
    int? barcodeId;

    on<GetRsAllocationsEvent>((event, emit) async {
      emit(RsAllocationLoading());
      final request = await rsAllocationUseCase.getRsAllocations();
      request.fold(
        (failure) {
          emit(RsAllocationFailure(failure: failure));
        },
        (listAllocations) {
          emit(RsAllocationSuccess(listRsAllocations: listAllocations));
        },
      );
    });

    on<GetRsItemEvent>((event, emit) async {
      emit(RsAllocationLoading());
      print(barcodeId.toString());
      final request = await rsAllocationUseCase.getRsReceivingItems(
        event.itemId,
      );
      request.fold(
        (failure) {
          emit(RsAllocationFailure(failure: failure));
        },
        (rsItem) {
          emit(RsReceivingItemSuccess(rsReceivingModel: rsItem));
          final totalItems = rsItem.receivingItems!.length;
          final verifiedItems = rsItem.receivingItems!
              .where((e) => e.storageName != null)
              .length;
          if (totalItems > 0 && totalItems == verifiedItems) {
            add(CompleteRsItemEvent());
          }
        },
      );
    });

    on<GetBarcodeEvent>((event, emit) async {
      final request = await rsAllocationUseCase.getBarcodeName(
        event.uniqueCode,
        event.lotNumber,
        event.productId,
      );
      request.fold(
        (failure) {
          emit(
            (state as RsReceivingItemSuccess).copyWith(
              barcodeNotFound: true,
              errorText: failure.message,
            ),
          );

          showToast(failure.message);
        },
        (rsItem) {
          barcodeId = rsItem.id!;
          emit(
            (state as RsReceivingItemSuccess).copyWith(
              storageName: rsItem.fullName,
              hasUniqueCode: true,
            ),
          );
        },
      );
    });

    on<PostRsItemEvent>((event, emit) async {
      final request = await rsAllocationUseCase.postRsItem(
        barcodeId!,
        event.receivingItem.product!.id!,
        event.receivingItem.lotNumber!,
        event.receivingItem.count!,
      );

      await request.fold(
        (failure) async {
          emit(
            (state as RsReceivingItemSuccess).copyWith(barcodeNotFound: true),
          );
          showToast(failure.message);
        },
        (done) async {
          if (rsId != null) {
            final request = await rsAllocationUseCase.getRsReceivingItems(
              rsId!,
            );
            await request.fold(
              (failure) async {
                emit(RsAllocationFailure(failure: failure));
              },
              (rsItem) async {
                emit(RsReceivingItemSuccess(rsReceivingModel: rsItem));

                final totalItems = rsItem.receivingItems!.length;
                final verifiedItems = rsItem.receivingItems!
                    .where((e) => e.storageName != null)
                    .length;

                if (totalItems > 0 && totalItems == verifiedItems) {
                  add(CompleteRsItemEvent());
                }
              },
            );
          }
        },
      );
    });

    on<CompleteRsItemEvent>((event, emit) async {
      print("Completeeeee");
      final request = await rsAllocationUseCase.completeRsItem(rsId!);
      request.fold(
        (failure) {
          emit(RsAllocationFailure(failure: failure));
        },
        (done) {
          emit(CompleteRsItemState());
        },
      );
    });
  }
}
