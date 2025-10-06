import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/models/manager_model.dart';

abstract class StoreManagerRepository {
  Future<Either<Failure, StoreManagerData>> getManagerDate();
}
