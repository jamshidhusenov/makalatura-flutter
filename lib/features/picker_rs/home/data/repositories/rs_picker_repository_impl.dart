import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/exceptions.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/data_sources/rs_picker_remote_data_source.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/rs_order_model.dart';
import 'package:makalatura/features/picker_rs/home/domain/repositories/rs_picker_repository.dart';

class RsPickerRepositoryImpl implements RsPickerRepository {
  final RsPickerRemoteDataSource rsPickerRemoteDataSource;

  RsPickerRepositoryImpl({required this.rsPickerRemoteDataSource});

  @override
  Future<Either<Failure, List<RsPickerModel>>> getRsPickers() async {
    try {
      final response = await rsPickerRemoteDataSource.getRsPickers();

      if (response.statusCode == 200) {
        List<RsPickerModel> listPickers = rsPickerModelFromJson(response.body);
        return Right(listPickers);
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
