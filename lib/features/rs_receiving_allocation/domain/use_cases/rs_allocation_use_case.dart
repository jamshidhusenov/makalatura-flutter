import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_barcode_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_receiving_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/repositories/rs_allocation_repository.dart';

class RsAllocationUseCase {
  final RsAllocationRepository repository;

  RsAllocationUseCase(this.repository);

  Future<Either<Failure, List<RsAllocationModel>>> getRsAllocations() async {
    return await repository.getRsAllocations();
  }

  Future<Either<Failure, RsReceivingModel>> getRsReceivingItems(
    String rsId,
  ) async {
    return await repository.getRsReceivingItems(rsId);
  }

  Future<Either<Failure, RsBarcodeModel>> getBarcodeName(
    String uniqueCode,
    int lotNumber,
    int productId,
  ) async {
    return await repository.getBarcodeName(uniqueCode, lotNumber, productId);
  }

  Future<Either<Failure, bool>> postRsItem(
    int storageId,
    int productId,
    int lotNumber,
    int quantity,
  ) async {
    return await repository.postRsItem(
      storageId,
      productId,
      lotNumber,
      quantity,
    );
  }

  Future<Either<Failure, bool>> completeRsItem(String id) async {
    return await repository.completeRsItem(id);
  }
}
