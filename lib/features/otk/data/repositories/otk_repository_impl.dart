import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/otk/data/data_sources/otk_remote_data_source.dart';
import 'package:makalatura/features/otk/data/models/from_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
import 'package:makalatura/features/otk/domain/repositories/otk_repository.dart';

class OtkRepositoryImpl implements OtkRepository {
  final OtkRemoteDataSource dataSource;

  OtkRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, WastePaperResponseModel>> getWastePaperList() async {
    try {
      final wastePaperList = await dataSource.getWastePaperList();
      return Right(wastePaperList);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> createWastePaper({
    required String carNumber,
    required int driverName,
    required int weightIn,
  }) async {
    try {
      final wastePaper = await dataSource.createWastePaper(
        carNumber: carNumber,
        driverName: driverName,
        weightIn: weightIn,
      );
      return Right(wastePaper);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> updateWastePaper({
    required int id,
    required int weightOut,
    required int? discountPercent,
    required int? discountWeight,
    required int pricePerKg,
    required String paymentType,
    required String comment,
    required bool isPaid,
  }) async {
    try {
      final success = await dataSource.updateWastePaper(
        id: id,
        weightOut: weightOut,
        discountPercent: discountPercent,
        discountWeight: discountWeight,
        pricePerKg: pricePerKg,
        paymentType: paymentType,
        comment: comment,
        isPaid: isPaid,
      );
      return Right(success);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<CassaModel>>> getCassaList() async {
    try {
      final cassaList = await dataSource.getCassaList();
      return Right(cassaList);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> createCassa({
    required String cashType,
    required int amount,
    required int? category,
    required String comment,
  }) async {
    try {
      final success = await dataSource.createCassa(
        cashType: cashType,
        amount: amount,
        category: category,
        comment: comment,
      );
      return Right(success);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<CassaCategoryModel>>>
  getCassaCategoryList() async {
    try {
      final categoryList = await dataSource.getCassaCategoryList();
      return Right(categoryList);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<FromModel>>> getFromModelList() async {
    try {
      final fromModelList = await dataSource.getFromModelList();
      return Right(fromModelList);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, WastePaperFullResponseModel>>
  getWastePaperFullList({
    int page = 1,
    int limit = 30,
  }) async {
    try {
      final wastePaperFullList = await dataSource.getWastePaperFullList(
        page: page,
        limit: limit,
      );
      return Right(wastePaperFullList);
    } catch (e) {
      return Left(
        ServerFailure(
          message: e.toString(),
          statusCode: 500,
          errorText: e.toString(),
        ),
      );
    }
  }
}
