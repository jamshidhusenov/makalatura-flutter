import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/repositories/receiving_repository.dart';

class ReceivingUseCase {
  final ReceivingRepository repository;

  ReceivingUseCase({required this.repository});

  Future<Either<Failure, List<ReceivingModel>>> getReceivingPurchases(
    String status,
  ) async {
    return await repository.getReceivingPurchases(status);
  }
}
