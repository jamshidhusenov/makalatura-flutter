part of 'receiving_purchase_bloc.dart';

sealed class ReceivingPurchaseEvent extends Equatable {}

class ListPurchasesEvent extends ReceivingPurchaseEvent {
  @override
  List<Object?> get props => [];
}

class CompletePurchasesEvent extends ReceivingPurchaseEvent {
  final String comment;
  final bool isReturn;

  CompletePurchasesEvent({required this.comment, required this.isReturn});
  @override
  List<Object?> get props => [];
}

class CancelPurchasesEvent extends ReceivingPurchaseEvent {
  @override
  List<Object?> get props => [];
}

class SendInoviceNumberImagesEvent extends ReceivingPurchaseEvent {
  final String invoiceNumber;
  final DateTime invoiceDate;
  final List<File> invoiceImages;

  final String carNumber;
  final File carImage;

  final String driverName;
  final File driverImage;

  SendInoviceNumberImagesEvent(
      {required this.invoiceNumber,
      required this.invoiceDate,
      required this.invoiceImages,
      required this.carNumber,
      required this.carImage,
      required this.driverName,
      required this.driverImage});
  @override
  List<Object?> get props => [];
}

class VerifyReceivingItemEvent extends ReceivingPurchaseEvent {
  final DateTime expireDate;
  final ReceivingItem receivingItem;
  final int verifyCount;

  VerifyReceivingItemEvent(
      {required this.expireDate,
      required this.receivingItem,
      required this.verifyCount});

  @override
  List<Object?> get props => [];
}

class VerifyMoreDateReceivingItemEvent extends ReceivingPurchaseEvent {
  final ReceivingItem receivingItem;
  final List<int> verifyCounts;
  final List<DateTime> expireDates;
  final String comment;

  VerifyMoreDateReceivingItemEvent({
    required this.verifyCounts,
    required this.receivingItem,
    required this.expireDates,
    required this.comment,
  });

  @override
  List<Object?> get props => [];
}
