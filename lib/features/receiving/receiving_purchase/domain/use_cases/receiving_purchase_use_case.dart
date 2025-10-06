import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/domain/repositories/receiving_purchase_repository.dart';

class ReceivingPurchaseUseCase {
  final ReceivingPurchaseRepository repository;

  ReceivingPurchaseUseCase(this.repository);

  Future<Either<Failure, ReceivingItemsModel>> getReceivingPurchases(
    String purchaseId,
    bool isAwait,
  ) async {
    return await repository.getReceivingPurchases(purchaseId);
  }

  Future<Either<Failure, bool>> completeReceivingPurchase(
    String comment,
    String purchaseId,
    List<ReceivingItem> purchaseItems,
    bool isReturn,
  ) async {
    return await repository.completeReceivingPurchase(
      comment,
      purchaseId,
      purchaseItems,
      isReturn,
    );
  }

  Future<Either<Failure, bool>> cancelReceivingPurchase(
    String purchaseId,
    List<ReceivingItem> purchaseItems,
  ) async {
    return await repository.cancelReceivingPurchase(purchaseId, purchaseItems);
  }

  Future<Either<Failure, bool>> sendInoiceCarImages(
    String purchaseid,
    String invoiceNumber,
    DateTime invoiceDate,
    List<File> invoiceImages,
    String carNumber,
    File carImage,
    String driverName,
    File driverImage,
  ) async {
    return await repository.sendInoiceCarImages(
      purchaseid,
      invoiceNumber,
      invoiceDate,
      invoiceImages,
      carNumber,
      carImage,
      driverName,
      driverImage,
    );
  }

  Future<Either<Failure, bool>> verifyReceivingItem(
    String orderId,
    ReceivingItem receivingItem,
    int verifyCount,
    DateTime expireDate,
  ) async {
    return await repository.verifyReceivingItem(
      orderId,
      receivingItem,
      verifyCount,
      expireDate,
    );
  }

  Future<Either<Failure, bool>> sendProductImagesComment(
    List<XFile> productImages,
    String comment,
    String receivingId,
  ) async {
    return await repository.sendProductImagesComment(
      productImages,
      comment,
      receivingId,
    );
  }

  Future<Either<Failure, bool>> verifyMoreDateReceiving(
    String orderId,
    ReceivingItem receivingItem,
    List<int> verifyCounts,
    List<DateTime> expireDates,
    String comment,
  ) async {
    return await repository.verifyMoreDateReceiving(
      orderId,
      receivingItem,
      verifyCounts,
      expireDates,
      comment,
    );
  }
}
