import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/otk/data/models/from_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_model.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
import 'package:makalatura/features/otk/domain/repositories/otk_repository.dart';

class OtkUseCase {
  final OtkRepository repository;

  OtkUseCase(this.repository);

  Future<Either<Failure, WastePaperResponseModel>> getWastePaperList() {
    return repository.getWastePaperList();
  }

  Future<Either<Failure, bool>> createWastePaper({
    required String carNumber,
    required int driverName,
    required int weightIn,
  }) {
    return repository.createWastePaper(
      carNumber: carNumber,
      driverName: driverName,
      weightIn: weightIn,
    );
  }

  Future<Either<Failure, bool>> updateWastePaper({
    required int id,
    required int weightOut,
    required int? discountPercent,
    required int? discountWeight,
    required int pricePerKg,
    required String paymentType,
    required String comment,
    required bool isPaid,
  }) {
    return repository.updateWastePaper(
      id: id,
      weightOut: weightOut,
      discountPercent: discountPercent,
      discountWeight: discountWeight,
      pricePerKg: pricePerKg,
      paymentType: paymentType,
      comment: comment,
      isPaid: isPaid,
    );
  }

  Future<Either<Failure, List<CassaModel>>> getCassaList() {
    return repository.getCassaList();
  }

  Future<Either<Failure, bool>> createCassa({
    required String cashType,
    required int amount,
    required int? category,
    required String comment,
  }) {
    return repository.createCassa(
      cashType: cashType,
      amount: amount,
      category: category,
      comment: comment,
    );
  }

  Future<Either<Failure, List<FromModel>>> getFromModelList() {
    return repository.getFromModelList();
  }

  Future<Either<Failure, List<CassaCategoryModel>>> getCassaCategoryList() {
    return repository.getCassaCategoryList();
  }

  Future<Either<Failure, WastePaperFullResponseModel>> getWastePaperFullList({
    int page = 1,
    int limit = 30,
  }) {
    return repository.getWastePaperFullList(
      page: page,
      limit: limit,
    );
  }
}
