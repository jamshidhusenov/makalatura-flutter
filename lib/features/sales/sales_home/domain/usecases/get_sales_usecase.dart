import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import '../repositories/sales_repository.dart';
import '../../data/remote/models/sales_model.dart';

class GetSalesUseCase {
  final SalesRepository repository;

  GetSalesUseCase({required this.repository});

  Future<Either<Failure, List<SalesModel>>> call() async {
    return await repository.getSales();
  }
}
