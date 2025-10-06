import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/models/manager_model.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/domain/repositories/manager_repository.dart';

class StoreManagerUseCase {
  final StoreManagerRepository repository;

  StoreManagerUseCase(this.repository);

  Future<Either<Failure, StoreManagerData>> getManagerData() async {
    return await repository.getManagerDate();
  }
}
