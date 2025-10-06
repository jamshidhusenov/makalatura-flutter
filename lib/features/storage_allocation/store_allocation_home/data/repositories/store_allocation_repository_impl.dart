import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/data_sources/store_allocation_remote_data_source.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/repositories/store_allocation_repository.dart';

class StoreAllocationRepositoryImpl implements StoreAllocationRepository {
  final StoreAllocationRemoteDataSource storeAllocationRemoteDataSource;

  StoreAllocationRepositoryImpl({
    required this.storeAllocationRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<StoreAllocationModel>>>
  getStoreAllocations() async {
    try {
      final response = await storeAllocationRemoteDataSource
          .getStoreAllocations();

      if (response.statusCode == 200) {
        List<StoreAllocationModel> listStoreAllocations =
            storeAllocationModelFromJson(response.body);
        return Right(listStoreAllocations);
      } else {
        return Left(
          ServerFailure(
            message: 'Server xatoligi',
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
  Future<Either<Failure, StoreItemModel>> getStoreItem(String id) async {
    try {
      final response = await storeAllocationRemoteDataSource.getStoreItem(id);

      if (response.statusCode == 200) {
        print(" /////// 1///////// //////");
        print(response.body);

        print(" /////// 2///////// //////");
        StoreItemModel storeItemModel = storeItemModelFromJson(response.body);

        return Right(storeItemModel);

        // if (storeItemModel.stockStorageInputAllocation?.isNotEmpty ?? false) {

        // } else {
        //   return Left(ServerFailure(
        //     message: 'Ma\'lumotlar topilmadi',
        //     statusCode: response.statusCode,
        //     errorText: 'Stock storage allocation is empty',
        //   ));
        // }
      } else {
        return Left(
          ServerFailure(
            message: 'Server xatoligi',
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
  Future<Either<Failure, bool>> checkStoreItem(
    StockStorageInputAllocation item,
  ) async {
    try {
      final response = await storeAllocationRemoteDataSource.checkStoreItem(
        item,
      );

      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: 'Server xatoligi',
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
  Future<Either<Failure, bool>> completeStoreItem(String id) async {
    try {
      final response = await storeAllocationRemoteDataSource.completeStoreItem(
        id,
      );

      if (response.statusCode == 200) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            message: 'Server xatoligi',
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
