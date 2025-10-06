import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/account/data/remote/data_sources/account_remote_data_source.dart';
import 'package:makalatura/features/account/data/remote/models/account_model.dart';
import 'package:makalatura/features/account/domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource remoteDataSource;

  AccountRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AccauntModel>> getAccountInfo() async {
    try {
      final response = await remoteDataSource.getAccountInfo();
      final accauntModel = accauntModelFromJson(response.body);
      if (response.statusCode == 200) {
        return Right(accauntModel);
      } else {
        ErrorResponse? errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: 'Request timeout',
          ),
        );
      }
    } catch (error) {
      return Left(
        ServerFailure(
          message: error.toString(),
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> deleteCard() async {
    try {
      final response = await remoteDataSource.deleteCard();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        ErrorResponse? errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: 'Request timeout',
          ),
        );
      }
    } catch (error) {
      return Left(
        ServerFailure(
          message: error.toString(),
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> createCard(
    int cardNumber,
    String cardDate,
  ) async {
    try {
      final response = await remoteDataSource.createCard(cardNumber, cardDate);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        ErrorResponse? errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: 'Request timeout',
          ),
        );
      }
    } catch (error) {
      return Left(
        ServerFailure(
          message: error.toString(),
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> verifyCard(int smsCode) async {
    try {
      final response = await remoteDataSource.verifyCard(smsCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        ErrorResponse? errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: 'Request timeout',
          ),
        );
      }
    } catch (error) {
      return Left(
        ServerFailure(
          message: error.toString(),
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    }
  }
}
