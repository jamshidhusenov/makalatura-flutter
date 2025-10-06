import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';
import 'package:makalatura/features/picker_rs/order/domain/use_cases/order_products_use_case.dart';

part 'rs_item_event.dart';
part 'rs_item_state.dart';

class RsPickerItemBloc extends Bloc<RsPickerItemEvent, RsPickerItemState> {
  final RsPickerItemUseCase rsPickerItemUseCase;
  final String orderId;

  RsPickerItemBloc(this.rsPickerItemUseCase, this.orderId)
    : super(ProductsInitial()) {
    on<ListRsPickerItemEvent>((event, emit) async {
      emit(RsPickerItemLoadingState());
      final request = await rsPickerItemUseCase.getProducts(orderId);
      request.fold(
        (failure) {
          emit(RsPickerItemFailure(failure: failure));
        },
        (products) {
          if (products.rcCollectionItems!.first.status == "wait") {
            emit(AllRsPickerItemState(pickerItemModel: products));
          } else {
            add(CompleteRs(orderProducts: products));
          }
        },
      );
    });

    on<CheckRsPickerItemEvent>((event, emit) async {
      final request = await rsPickerItemUseCase.checkProduct(
        orderId,
        event.productId,
        event.allocationId,
        event.verifiedCount,
        event.lotNumber,
      );
      await request.fold(
        (failure) async {
          emit(RsPickerItemFailure(failure: failure));
        },
        (done) async {
          final request = await rsPickerItemUseCase.getProducts(orderId);
          await request.fold(
            (failure) async {
              emit(RsPickerItemFailure(failure: failure));
            },
            (pickerItemModel) async {
              if (pickerItemModel.rcCollectionItems!.first.status == "wait") {
                emit(AllRsPickerItemState(pickerItemModel: pickerItemModel));
              } else {
                add(CompleteRs(orderProducts: pickerItemModel));
              }
            },
          );
        },
      );
    });

    on<CompleteRs>((event, emit) async {
      emit(RsPickerItemLoadingState());
      final request = await rsPickerItemUseCase.completeCollection(
        orderId,
        event.orderProducts.rcCollectionItems!,
      );
      request.fold(
        (failure) {
          emit(RsPickerItemFailure(failure: failure));
        },
        (done) {
          emit(CompletedRs());
        },
      );
    });
  }
}
