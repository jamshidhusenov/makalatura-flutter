import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/cilient_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sale_product_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_complete_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_item_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/user_type_model.dart';

abstract class SalesRepository {
  Future<Either<Failure, List<SalesModel>>> getSales({String? status});
  Future<Either<Failure, ClientModel>> getClients({
    String? phone,
    int page = 1,
  });
  Future<Either<Failure, SalesModel>> createSale(int clientId, int userTypeId);
  Future<Either<Failure, SalesModel>> updateSale(SalesModel sale);
  Future<Either<Failure, bool>> deleteSale(int id);
  Future<Either<Failure, SalesCompleteModel>> completeSales(int id);
  Future<Either<Failure, bool>> createOrderItem(
    int productId,
    int storageItemId,
    int quantity,
    int orderId,
  );
  Future<Either<Failure, SalesItemModel>> getSaleById(int id);
  Future<Either<Failure, SaleProductModel>> getSaleProduct(
    String uniqueCode,
    String barcode,
  );
  Future<Either<Failure, List<UserTypeModel>>> getUserTypes();
}
