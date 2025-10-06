import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/cilient_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sale_product_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_complete_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_item_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/user_type_model.dart';
import 'package:makalatura/features/sales/sales_home/domain/repositories/sales_repository.dart';

class SalesUseCase {
  final SalesRepository repository;

  SalesUseCase({required this.repository});

  // Get all sales with optional status filter
  Future<Either<Failure, List<SalesModel>>> getSales({String? status}) async {
    return await repository.getSales(status: status);
  }

  Future<Either<Failure, bool>> createOrderItem(
    int productId,
    int storageItemId,
    int quantity,
    int orderId,
  ) async {
    return await repository.createOrderItem(
      productId,
      storageItemId,
      quantity,
      orderId,
    );
  }

  Future<Either<Failure, SalesCompleteModel>> completeSales(int id) async {
    return await repository.completeSales(id);
  }

  Future<Either<Failure, List<UserTypeModel>>> getUserTypes() async {
    return await repository.getUserTypes();
  }

  Future<Either<Failure, ClientModel>> getClients({
    String? phone,
    int page = 1,
  }) async {
    return await repository.getClients(phone: phone, page: page);
  }

  Future<Either<Failure, SaleProductModel>> getSaleProduct(
    String uniqueCode,
    String barcode,
  ) async {
    return await repository.getSaleProduct(uniqueCode, barcode);
  }

  // Create a new sale
  Future<Either<Failure, SalesModel>> createSale(
    int clientId,
    int userTypeId,
  ) async {
    return await repository.createSale(clientId, userTypeId);
  }

  // Update an existing sale
  Future<Either<Failure, SalesModel>> updateSale(SalesModel sale) async {
    return await repository.updateSale(sale);
  }

  // Delete a sale
  Future<Either<Failure, bool>> deleteSale(int id) async {
    return await repository.deleteSale(id);
  }

  // Get a single sale by ID
  Future<Either<Failure, SalesItemModel>> getSaleById(int id) async {
    return await repository.getSaleById(id);
  }
}
