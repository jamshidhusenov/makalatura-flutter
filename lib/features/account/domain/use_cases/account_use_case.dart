import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/account/data/remote/models/account_model.dart';
import 'package:makalatura/features/account/domain/repositories/account_repository.dart';

class AccountUseCase {
  final AccountRepository repository;

  AccountUseCase({required this.repository});

  Future<Either<Failure, AccauntModel>> getAccountInfo() async {
    return await repository.getAccountInfo();
  }

  Future<Either<Failure, bool>> deleteCard() async {
    return await repository.deleteCard();
  }

  Future<Either<Failure, bool>> createCard(
    int cardNumber,
    String cardDate,
  ) async {
    return await repository.createCard(cardNumber, cardDate);
  }

  Future<Either<Failure, bool>> verifyCard(int smsCode) async {
    return await repository.verifyCard(smsCode);
  }
}
