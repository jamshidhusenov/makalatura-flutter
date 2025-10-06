import 'dart:convert';
import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/data_sources/manager_remote_data_source.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/models/manager_model.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/domain/repositories/manager_repository.dart';

class StoreManagerRepositoryImpl implements StoreManagerRepository {
  final StoreManagerRemoteDataSource remoteDataSource;

  StoreManagerRepositoryImpl({required this.remoteDataSource});

  // bu uslubda repository yasash confliglada qiynidi
  // GPTdan code ni yaxshilaberishini so'ren
  // va hamma

  @override
  Future<Either<Failure, StoreManagerData>> getManagerDate() async {
    try {
      final response = await remoteDataSource.getManagerData();
      if (response.statusCode == 200) {
        final String decodedBody = utf8.decode(response.bodyBytes);
        final data = json.decode(decodedBody);
        return Right(StoreManagerData.fromJson(data));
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
