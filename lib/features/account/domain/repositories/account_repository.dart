import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/account/data/remote/models/account_model.dart';

abstract class AccountRepository {
  Future<Either<Failure, AccauntModel>> getAccountInfo();
  Future<Either<Failure, bool>> deleteCard();
  Future<Either<Failure, bool>> createCard(int cardNumber, String cardDate);
  Future<Either<Failure, bool>> verifyCard(int smsCode);
}
