import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/data_sources/receiving_remote_data_source.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/repositories/receiving_repository.dart';

class ReceivingRepositoryImpl implements ReceivingRepository {
  final ReceivingRemoteDataSource receivingRemoteDataSource;

  ReceivingRepositoryImpl({required this.receivingRemoteDataSource});

  @override
  Future<Either<Failure, List<ReceivingModel>>> getReceivingPurchases(
    String status,
  ) async {
    try {
      final response = await receivingRemoteDataSource.getReceivingPurchases(
        status,
      );

      LoggerService.i(response.body);

      if (response.statusCode == 200) {
        List<ReceivingModel> listReceivingPurchases = receivingModelFromJson(
          response.body,
        );
        if (listReceivingPurchases.isNotEmpty) {
          return Right(listReceivingPurchases);
        } else {
          return const Left(
            ServerFailure(
              message: 'Ma\'lumotlar topilmadi',
              statusCode: 404,
              errorText: 'Empty list',
            ),
          );
        }
      } else {
        return Left(
          ServerFailure(
            message: 'Server xatoligi',
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
    } on TimeoutException {
      return const Left(
        ServerFailure(
          message: 'Sorov vaqti tugadi',
          statusCode: 408,
          errorText: 'Request timeout',
        ),
      );
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
          errorText: e.errorText,
        ),
      );
    } catch (e) {
      return Left(
        ServerFailure(
          message: 'Kutilmagan xatolik yuz berdi',
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }
}
