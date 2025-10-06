import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';

abstract class StoreAllocationRepository {
  Future<Either<Failure, List<StoreAllocationModel>>> getStoreAllocations();
  Future<Either<Failure, StoreItemModel>> getStoreItem(String id);
  Future<Either<Failure, bool>> checkStoreItem(
    StockStorageInputAllocation item,
  );
  Future<Either<Failure, bool>> completeStoreItem(String id);
}
