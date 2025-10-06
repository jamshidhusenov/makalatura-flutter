import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/data_sources/sales_remote_data_source.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/cilient_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sale_product_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_complete_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_item_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/user_type_model.dart';
import 'package:makalatura/features/sales/sales_home/domain/repositories/sales_repository.dart';

class SalesRepositoryImpl implements SalesRepository {
  final SalesRemoteDataSource remoteDataSource;

  SalesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SalesModel>>> getSales({String? status}) async {
    try {
      final response = await remoteDataSource.getSales(status: status);
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final sales = jsonList
            .map((json) => SalesModel.fromJson(json))
            .toList();
        return Right(sales);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, SalesModel>> createSale(
    int clientId,
    int userTypeId,
  ) async {
    try {
      final response = await remoteDataSource.createSale(clientId, userTypeId);
      if (response.statusCode == 201) {
        final json = jsonDecode(response.body);
        return Right(SalesModel.fromJson(json));
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, SalesModel>> updateSale(SalesModel sale) async {
    try {
      final response = await remoteDataSource.updateSale(
        sale.id,
        sale.toJson(),
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Right(SalesModel.fromJson(json));
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, bool>> deleteSale(int id) async {
    try {
      final response = await remoteDataSource.deleteSale(id);
      if (response.statusCode == 204) {
        return const Right(true);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, SalesItemModel>> getSaleById(int id) async {
    try {
      final response = await remoteDataSource.getSaleById(id);
      if (response.statusCode == 200) {
        return Right(salesItemModelFromJson(response.body));
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, List<UserTypeModel>>> getUserTypes() async {
    try {
      final response = await remoteDataSource.getUserTypes();
      if (response.statusCode == 200) {
        List<UserTypeModel> list = userTypeModelFromJson(response.body);
        return Right(list);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, ClientModel>> getClients({
    String? phone,
    int page = 1,
  }) async {
    try {
      final response = await remoteDataSource.getClients(
        phone: phone,
        page: page,
      );
      print('Client API Response: ${response.body}');
      if (response.statusCode == 200) {
        ClientModel clientModel = clientModelFromJson(response.body);
        print('Parsed Client Model: $clientModel');
        return Right(clientModel);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, SaleProductModel>> getSaleProduct(
    String uniqueCode,
    String barcode,
  ) async {
    print(
      'Getting Sale Product with Unique Code: $uniqueCode, Barcode: $barcode',
    );
    try {
      final response = await remoteDataSource.getSaleProduct(
        uniqueCode: uniqueCode,
        barcode: barcode,
      );
      if (response.statusCode == 200) {
        SaleProductModel sales = saleProductModelFromJson(response.body);
        return Right(sales);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, bool>> createOrderItem(
    int productId,
    int storageItemId,
    int quantity,
    int orderId,
  ) async {
    try {
      final response = await remoteDataSource.createOrderItem(
        productId: productId,
        storageItemId: storageItemId,
        quantity: quantity,
        orderId: orderId,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
  Future<Either<Failure, SalesCompleteModel>> completeSales(int id) async {
    try {
      final response = await remoteDataSource.completeSales(id);
      if (response.statusCode == 200 || response.statusCode == 201) {
        SalesCompleteModel sales = salesCompleteModelFromJson(response.body);
        return Right(sales);
      } else {
        ErrorResponse errorResponse = errorResponseFromJson(response.body);
        return Left(
          ServerFailure(
            message: errorResponse.detail ?? response.body,
            statusCode: response.statusCode,
            errorText: response.body,
          ),
        );
      }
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
