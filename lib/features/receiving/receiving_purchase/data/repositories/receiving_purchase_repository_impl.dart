import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/data_sources/receiving_purchase_remote_data_source.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/domain/repositories/receiving_purchase_repository.dart';

class ReceivingPurchaseRepositoryImpl implements ReceivingPurchaseRepository {
  final ReceivingPurchaseRemoteDataSource receivingPurchaseRemoteDataSource;

  ReceivingPurchaseRepositoryImpl({
    required this.receivingPurchaseRemoteDataSource,
  });

  @override
  Future<Either<Failure, ReceivingItemsModel>> getReceivingPurchases(
    String purchaseId,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .getReceivingPurchases(purchaseId);

      if (response.statusCode == 200) {
        LoggerService.i(response.body);
        final decodedJson = json.decode(utf8.decode(response.bodyBytes));
        ReceivingItemsModel receivingItems = ReceivingItemsModel.fromJson(
          decodedJson,
        );
        return Right(receivingItems);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> completeReceivingPurchase(
    String comment,
    String orderId,
    List<ReceivingItem> receivingItems,
    bool isReturn,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .completeReceivingPurchase(
            comment,
            orderId,
            receivingItems,
            isReturn,
          );

      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        ErrorResponse errorResponse = ErrorResponse.fromJson(
          json.decode(response.body),
        );
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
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
    try {
      final response = await receivingPurchaseRemoteDataSource
          .sendInoiceCarImages(
            purchaseid,
            invoiceNumber,
            invoiceDate,
            invoiceImages,
            carNumber,
            carImage,
            driverName,
            driverImage,
          );

      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> verifyReceivingItem(
    String orderId,
    ReceivingItem receivingItem,
    int verifyCount,
    DateTime expireDate,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .verifyReceivingItem(orderId, receivingItem, verifyCount, expireDate);

      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> verifyMoreDateReceiving(
    String orderId,
    ReceivingItem receivingItem,
    List<int> verifyCounts,
    List<DateTime> expireDates,
    String comment,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .verifyMoreDateReceiving(
            orderId,
            receivingItem,
            verifyCounts,
            expireDates,
            comment,
          );
      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> cancelReceivingPurchase(
    String orderId,
    List<ReceivingItem> receivingItems,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .cancelReceivingPurchase(orderId, receivingItems);
      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> sendProductImagesComment(
    List<XFile> productImages,
    String comment,
    String receivingId,
  ) async {
    try {
      final response = await receivingPurchaseRemoteDataSource
          .sendProductImagesComment(productImages, comment, receivingId);
      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }
}
