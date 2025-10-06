import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/data_sources/rs_picker_item_remote_data_source.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';
import 'package:makalatura/features/picker_rs/order/domain/repositories/rs_picker_item_repository.dart';

class RsPickerItemRepositoryImpl implements RsPickerItemRepository {
  final RsPickerItemRemoteDataSource rsPickerItemRemoteDataSource;

  RsPickerItemRepositoryImpl({required this.rsPickerItemRemoteDataSource});

  @override
  Future<Either<Failure, RsPickerItemModel>> getProducts(String orderId) async {
    try {
      final response = await rsPickerItemRemoteDataSource.getProducts(orderId);

      if (response.statusCode == 200) {
        RsPickerItemModel products = rsPickerItemModelFromJson(response.body);
        return Right(products);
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
          message: 'Kutilmagan xatolik yuz berdi',
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> checkProduct(
    String orderId,
    String productId,
    String allocationId,
    int verifiedCount,
    String lotNumber,
  ) async {
    try {
      final response = await rsPickerItemRemoteDataSource.checkProduct(
        orderId,
        productId,
        allocationId,
        verifiedCount,
        lotNumber,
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
          message: 'Kutilmagan xatolik yuz berdi',
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> completeCollection(
    String orderId,
    List<RcCollectionItem> rcCollectionItems,
  ) async {
    try {
      final response = await rsPickerItemRemoteDataSource.completeCollection(
        orderId,
        rcCollectionItems,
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
          message: 'Kutilmagan xatolik yuz berdi',
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }
}
