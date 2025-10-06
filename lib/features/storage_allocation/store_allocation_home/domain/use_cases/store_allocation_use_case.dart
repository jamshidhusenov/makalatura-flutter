import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/repositories/store_allocation_repository.dart';

class StoreAllocationUseCase {
  final StoreAllocationRepository repository;

  StoreAllocationUseCase(this.repository);

  Future<Either<Failure, List<StoreAllocationModel>>>
  getStoreAllocations() async {
    return await repository.getStoreAllocations();
  }

  Future<Either<Failure, StoreItemModel>> getStoreItem(String id) async {
    return await repository.getStoreItem(id);
  }

  Future<Either<Failure, bool>> checkStoreItem(
    StockStorageInputAllocation item,
  ) async {
    return await repository.checkStoreItem(item);
  }

  Future<Either<Failure, bool>> completeStoreItem(String id) async {
    return await repository.completeStoreItem(id);
  }
}
