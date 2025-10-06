import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/data_sources/rs_allocation_remote_data_source.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_barcode_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_receiving_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/repositories/rs_allocation_repository.dart';

class RsAllocationRepositoryImpl implements RsAllocationRepository {
  final RsAllocationRemoteDataSource rsAllocationRemoteDataSource;

  RsAllocationRepositoryImpl({required this.rsAllocationRemoteDataSource});

  @override
  Future<Either<Failure, List<RsAllocationModel>>> getRsAllocations() async {
    try {
      final response = await rsAllocationRemoteDataSource.getRsAllocations();
      LoggerService.i(
        "getRsAllocations() [Status: ${response.statusCode}] -----> ${response.body}",
      );

      if (response.statusCode == 200) {
        List<RsAllocationModel> listRsAllocations = rsAllocationModelFromJson(
          response.body,
        );
        return Right(listRsAllocations);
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
      LoggerService.i("getRsAllocations() [ERROR] -----> $e");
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
  Future<Either<Failure, bool>> completeRsItem(String id) async {
    try {
      final response = await rsAllocationRemoteDataSource.completeRsItem(id);
      LoggerService.i(
        "completeRsItem() [Status: ${response.statusCode}] -----> ${response.body}",
      );
      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        String errorText =
            errorResponseFromJson(response.body).detail ?? 'Noma\'lum xatolik';
        return Left(
          ServerFailure(
            message: response.body,
            statusCode: response.statusCode,
            errorText: errorText,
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
      LoggerService.i("completeRsItem() [ERROR] -----> $e");
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  RsReceivingModel _addStorageNameToReceivingItems(
    RsReceivingModel rsReceivingModel,
  ) {
    List<ReceivingItem> nullItems = [];
    List<ReceivingItem> notNullItems = [];

    for (var item in rsReceivingModel.receivingItems!) {
      if (item.storageName == null) {
        nullItems.add(item);
      } else {
        notNullItems.add(item);
      }
    }

    rsReceivingModel.receivingItems = [...nullItems, ...notNullItems];

    return rsReceivingModel;
  }

  @override
  Future<Either<Failure, RsReceivingModel>> getRsReceivingItems(
    String rsId,
  ) async {
    try {
      final response = await rsAllocationRemoteDataSource.getRsReceivingItems(
        rsId,
      );
      LoggerService.i(
        "getRsReceivingItems() [Status: ${response.statusCode}] -----> ${response.body}",
      );

      if (response.statusCode == 200) {
        RsReceivingModel rsReceivingItems = rsReceivingModelFromJson(
          response.body,
        );

        return Right(_addStorageNameToReceivingItems(rsReceivingItems));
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
      LoggerService.i("getRsReceivingItems() [ERROR] -----> $e");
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
  Future<Either<Failure, RsBarcodeModel>> getBarcodeName(
    String uniqueCode,
    int lotNumber,
    int productId,
  ) async {
    try {
      final response = await rsAllocationRemoteDataSource.getBarcodeName(
        uniqueCode,
        lotNumber,
        productId,
      );
      LoggerService.i(
        "getBarcodeName() [Status: ${response.statusCode}] -----> ${response.body}",
      );

      if (response.statusCode == 200) {
        RsBarcodeModel rsBarcodeModel = rsBarcodeModelFromJson(response.body);
        return Right(rsBarcodeModel);
      } else {
        String errorText =
            errorResponseFromJson(response.body).detail ?? 'Noma\'lum xatolik';
        return Left(
          ServerFailure(
            message: errorText,
            statusCode: response.statusCode,
            errorText: errorText,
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
      LoggerService.i("getBarcodeName() [ERROR] -----> $e");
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
  Future<Either<Failure, bool>> postRsItem(
    int storageId,
    int productId,
    int lotNumber,
    int quantity,
  ) async {
    try {
      final response = await rsAllocationRemoteDataSource.postRsItem(
        storageId,
        productId,
        lotNumber,
        quantity,
      );
      LoggerService.i(
        "postRsItem() [Status: ${response.statusCode}] -----> ${response.body}",
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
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
      LoggerService.i("postRsItem() [ERROR] -----> $e");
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
