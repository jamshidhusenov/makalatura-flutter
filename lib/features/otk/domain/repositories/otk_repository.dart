import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
import 'package:makalatura/features/otk/data/models/from_model.dart';

abstract class OtkRepository {
  Future<Either<Failure, WastePaperResponseModel>> getWastePaperList();
  Future<Either<Failure, List<FromModel>>> getFromModelList();
  Future<Either<Failure, bool>> createWastePaper({
    required String carNumber,
    required int driverName,
    required int weightIn,
  });
  Future<Either<Failure, bool>> updateWastePaper({
    required int id,
    required int weightOut,
    required int? discountPercent,
    required int? discountWeight,
    required int pricePerKg,
    required String paymentType,
    required String comment,
    required bool isPaid,
  });
  Future<Either<Failure, List<CassaModel>>> getCassaList();
  Future<Either<Failure, bool>> createCassa({
    required String cashType,
    required int amount,
    required int? category,
    required String comment,
  });
  Future<Either<Failure, List<CassaCategoryModel>>> getCassaCategoryList();
  Future<Either<Failure, WastePaperFullResponseModel>> getWastePaperFullList({
    int page = 1,
    int limit = 30,
  });
}
