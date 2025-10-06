import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/login/domain/entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> loginUser(String phoneNumber, String password);
}
