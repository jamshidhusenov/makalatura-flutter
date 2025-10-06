import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/rs_order_model.dart';

abstract class RsPickerRepository {
  Future<Either<Failure, List<RsPickerModel>>> getRsPickers();
}
