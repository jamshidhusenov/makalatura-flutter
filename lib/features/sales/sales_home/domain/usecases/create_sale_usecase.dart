import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import '../repositories/sales_repository.dart';
import '../../data/remote/models/sales_model.dart';

class CreateSaleUseCase {
  final SalesRepository repository;

  CreateSaleUseCase({required this.repository});

  Future<Either<Failure, SalesModel>> call(int clientId, int userTypeId) async {
    return await repository.createSale(clientId, userTypeId);
  }
}
