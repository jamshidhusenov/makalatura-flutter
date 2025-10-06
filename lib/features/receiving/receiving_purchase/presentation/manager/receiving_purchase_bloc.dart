import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/domain/use_cases/receiving_purchase_use_case.dart';

part 'receiving_purchase_event.dart';

part 'receiving_purchase_state.dart';

class ReceivingPurchaseBloc
    extends Bloc<ReceivingPurchaseEvent, ReceivingPurchaseState> {
  final ReceivingPurchaseUseCase receivingPurchaseUseCase;
  final String purchaseId;

  ReceivingPurchaseBloc(this.receivingPurchaseUseCase, this.purchaseId)
    : super(ReceivingPurchasesInitial()) {
    on<ListPurchasesEvent>((event, emit) async {
      emit(ReceivingPurchasesLoadingState());
      final request = await receivingPurchaseUseCase.getReceivingPurchases(
        purchaseId,
        true,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (receivingItems) async {
          emit(AllReceivingPurchasesState(receivingItems: receivingItems));

          // Check if all items are verified and trigger CompletePurchasesEvent
          if (receivingItems.receivingItems != null) {
            final totalItems = receivingItems.receivingItems!.length;
            final verifiedItems = receivingItems.receivingItems!
                .where((e) => e.count == e.verifiedCount)
                .length;

            if (totalItems > 0 && totalItems == verifiedItems) {
              add(
                CompletePurchasesEvent(
                  comment: 'Auto-completed: All items verified',
                  isReturn: false,
                ),
              );
            }
          }
        },
      );
    });

    on<CompletePurchasesEvent>((event, emit) async {
      emit(ReceivingPurchasesLoadingState());
      final request = await receivingPurchaseUseCase.getReceivingPurchases(
        purchaseId,
        false,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (listProducts) async {
          final request2 = await receivingPurchaseUseCase
              .completeReceivingPurchase(
                event.comment,
                purchaseId,
                listProducts.receivingItems!,
                event.isReturn,
              );
          await request2.fold(
            (failure) async {
              emit(ReceivingPurchaseFailure(failure: failure));
            },
            (done) async {
              if (done) {
                emit(CompletedReceivingPurchase());
              } else {
                // emit(AddedReceivingPurchaseState(listProducts: listProducts));
              }
            },
          );
        },
      );
    });

    on<CancelPurchasesEvent>((event, emit) async {
      emit(ReceivingPurchasesLoadingState());
      final request = await receivingPurchaseUseCase.getReceivingPurchases(
        purchaseId,
        false,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (listProducts) async {
          final request2 = await receivingPurchaseUseCase
              .cancelReceivingPurchase(
                purchaseId,
                listProducts.receivingItems!,
              );
          await request2.fold(
            (failure) async {
              emit(ReceivingPurchaseFailure(failure: failure));
            },
            (done) async {
              if (done) {
                emit(CancelReceivingPurchasesState());
              }
            },
          );
        },
      );
    });

    on<SendInoviceNumberImagesEvent>((event, emit) async {
      emit(ReceivingPurchasesLoadingState());
      final request = await receivingPurchaseUseCase.sendInoiceCarImages(
        purchaseId,
        event.invoiceNumber,
        event.invoiceDate,
        event.invoiceImages,
        event.carNumber,
        event.carImage,
        event.driverName,
        event.driverImage,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (done) async {
          if (!done) return;

          final purchaseRequest = await receivingPurchaseUseCase
              .getReceivingPurchases(purchaseId, true);
          await purchaseRequest.fold(
            (failure) async {
              emit(ReceivingPurchaseFailure(failure: failure));
            },
            (receivingItems) async {
              emit(AllReceivingPurchasesState(receivingItems: receivingItems));

              if (receivingItems.receivingItems != null) {
                final totalItems = receivingItems.receivingItems!.length;
                final verifiedItems = receivingItems.receivingItems!
                    .where((e) => e.count == e.verifiedCount)
                    .length;

                if (totalItems > 0 && totalItems == verifiedItems) {
                  add(
                    CompletePurchasesEvent(
                      comment: 'Auto-completed: All items verified',
                      isReturn: false,
                    ),
                  );
                }
              }
            },
          );
        },
      );
    });

    on<VerifyReceivingItemEvent>((event, emit) async {
      final request = await receivingPurchaseUseCase.verifyReceivingItem(
        purchaseId,
        event.receivingItem,
        event.verifyCount,
        event.expireDate,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (done) async {
          if (!done) return;

          final purchaseRequest = await receivingPurchaseUseCase
              .getReceivingPurchases(purchaseId, true);
          await purchaseRequest.fold(
            (failure) async {
              emit(ReceivingPurchaseFailure(failure: failure));
            },
            (receivingItems) async {
              emit(AllReceivingPurchasesState(receivingItems: receivingItems));

              if (receivingItems.receivingItems != null) {
                final totalItems = receivingItems.receivingItems!.length;
                final verifiedItems = receivingItems.receivingItems!
                    .where((e) => e.count == e.verifiedCount)
                    .length;

                if (totalItems > 0 && totalItems == verifiedItems) {
                  add(
                    CompletePurchasesEvent(
                      comment: 'Auto-completed: All items verified',
                      isReturn: false,
                    ),
                  );
                }
              }
            },
          );
        },
      );
    });

    on<VerifyMoreDateReceivingItemEvent>((event, emit) async {
      final request = await receivingPurchaseUseCase.verifyMoreDateReceiving(
        purchaseId,
        event.receivingItem,
        event.verifyCounts,
        event.expireDates,
        event.comment,
      );
      await request.fold(
        (failure) async {
          emit(ReceivingPurchaseFailure(failure: failure));
        },
        (done) async {
          if (!done) return;

          final purchaseRequest = await receivingPurchaseUseCase
              .getReceivingPurchases(purchaseId, true);
          await purchaseRequest.fold(
            (failure) async {
              emit(ReceivingPurchaseFailure(failure: failure));
            },
            (receivingItems) async {
              emit(AllReceivingPurchasesState(receivingItems: receivingItems));

              if (receivingItems.receivingItems != null) {
                final totalItems = receivingItems.receivingItems!.length;
                final verifiedItems = receivingItems.receivingItems!
                    .where((e) => e.count == e.verifiedCount)
                    .length;

                if (totalItems > 0 && totalItems == verifiedItems) {
                  add(
                    CompletePurchasesEvent(
                      comment: 'Auto-completed: All items verified',
                      isReturn: false,
                    ),
                  );
                }
              }
            },
          );
        },
      );
    });
  }
}
