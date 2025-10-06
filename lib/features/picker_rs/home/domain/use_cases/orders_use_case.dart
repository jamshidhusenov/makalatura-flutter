import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/rs_order_model.dart';
import 'package:makalatura/features/picker_rs/home/domain/repositories/rs_picker_repository.dart';

class RsPickerUseCase {
  final RsPickerRepository repository;
  RsPickerUseCase(this.repository);
  Future<Either<Failure, List<RsPickerModel>>> getRsPickers() async {
    return await repository.getRsPickers();
  }
}
