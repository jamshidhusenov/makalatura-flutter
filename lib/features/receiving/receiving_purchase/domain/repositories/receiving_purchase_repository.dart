import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';

abstract class ReceivingPurchaseRepository {
  Future<Either<Failure, ReceivingItemsModel>> getReceivingPurchases(
    String purchaseId,
  );

  Future<Either<Failure, bool>> completeReceivingPurchase(
    String comment,
    String orderId,
    List<ReceivingItem> receivingItems,
    bool isReturn,
  );

  Future<Either<Failure, bool>> cancelReceivingPurchase(
    String orderId,
    List<ReceivingItem> receivingItems,
  );

  Future<Either<Failure, bool>> sendProductImagesComment(
    List<XFile> productImages,
    String comment,
    String receivingId,
  );

  Future<Either<Failure, bool>> sendInoiceCarImages(
    String purchaseid,
    String invoiceNumber,
    DateTime invoiceDate,
    List<File> invoiceImages,
    String carNumber,
    File carImage,
    String driverName,
    File driverImage,
  );
  //
  Future<Either<Failure, bool>> verifyReceivingItem(
    String orderId,
    ReceivingItem receivingItem,
    int verifyCount,
    DateTime expireDate,
  );
  Future<Either<Failure, bool>> verifyMoreDateReceiving(
    String orderId,
    ReceivingItem receivingItem,
    List<int> verifyCounts,
    List<DateTime> expireDates,
    String comment,
  );

  ///
}
