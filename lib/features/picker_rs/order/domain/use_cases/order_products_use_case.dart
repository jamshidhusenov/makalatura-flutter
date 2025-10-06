import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';
import 'package:makalatura/features/picker_rs/order/domain/repositories/rs_picker_item_repository.dart';

class RsPickerItemUseCase {
  final RsPickerItemRepository repository;

  RsPickerItemUseCase(this.repository);

  Future<Either<Failure, RsPickerItemModel>> getProducts(String orderId) async {
    return await repository.getProducts(orderId);
  }

  Future<Either<Failure, bool>> checkProduct(
    String orderId,
    String productId,
    String allocationId,
    int verifiedCount,
    String lotNumber,
  ) async {
    return await repository.checkProduct(
      orderId,
      productId,
      allocationId,
      verifiedCount,
      lotNumber,
    );
  }

  Future<Either<Failure, bool>> completeCollection(
    String orderId,
    List<RcCollectionItem> rcCollectionItems,
  ) async {
    return await repository.completeCollection(orderId, rcCollectionItems);
  }

  // Future<Either<Failure, bool>> orderCompletion(String orderId, List<CollectionItem> collectionItems)async{
  //   return await repository.orderCompletion(orderId, collectionItems);
  // }
}
