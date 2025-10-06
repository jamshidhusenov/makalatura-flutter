import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_barcode_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_receiving_model.dart';

abstract class RsAllocationRepository {
  Future<Either<Failure, List<RsAllocationModel>>> getRsAllocations();
  Future<Either<Failure, RsReceivingModel>> getRsReceivingItems(String rsId);
  Future<Either<Failure, RsBarcodeModel>> getBarcodeName(
    String uniqueCode,
    int lotNumber,
    int productId,
  );

  Future<Either<Failure, bool>> postRsItem(
    int storageId,
    int productId,
    int lotNumber,
    int quantity,
  );

  Future<Either<Failure, bool>> completeRsItem(String id);
}
