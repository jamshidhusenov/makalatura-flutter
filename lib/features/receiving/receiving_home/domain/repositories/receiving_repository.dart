import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';

abstract class ReceivingRepository {
  Future<Either<Failure, List<ReceivingModel>>> getReceivingPurchases(
    String status,
  );
}
