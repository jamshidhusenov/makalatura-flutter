import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';

abstract class RsPickerItemRepository {
  Future<Either<Failure, RsPickerItemModel>> getProducts(String orderId);

  Future<Either<Failure, bool>> checkProduct(
    String orderId,
    String productId,
    String allocationId,
    int verifiedCount,
    String lotNumber,
  );

  Future<Either<Failure, bool>> completeCollection(
    String orderId,
    List<RcCollectionItem> rcCollectionItems,
  );

  // checkProduct(String orderId , String origin , CollectionItem collectionItem)
  // Future<Either<Failure, bool>> orderCompletion(
  //   String orderId,
  //   List<CollectionItem> collectionItems,
  // );
}
