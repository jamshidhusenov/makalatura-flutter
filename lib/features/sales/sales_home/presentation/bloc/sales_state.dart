import 'package:makalatura/features/sales/sales_home/data/remote/models/cilient_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sale_product_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_complete_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_item_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_model.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/user_type_model.dart';

abstract class SalesState {}

class SalesInitial extends SalesState {}

class SalesLoading extends SalesState {}

class CreateOrderItem extends SalesState {}

class SalesLoaded extends SalesState {
  final List<SalesModel> sales;
  SalesLoaded(this.sales);
}

class SingleSaleLoaded extends SalesState {
  final SalesItemModel sale;
  SingleSaleLoaded(this.sale);
}

class CompleteSaleState extends SalesState {
  final SalesCompleteModel sale;
  CompleteSaleState(this.sale);
}

class SaleCreated extends SalesState {
  final SalesModel sale;
  SaleCreated(this.sale);
}

class SaleProductState extends SalesState {
  final SaleProductModel productModel;
  SaleProductState(this.productModel);
}

class SaleUpdated extends SalesState {
  final SalesModel sale;
  SaleUpdated(this.sale);
}

class SaleDeleted extends SalesState {}

class UserTypesLoaded extends SalesState {
  final List<UserTypeModel> userTypes;
  UserTypesLoaded(this.userTypes);
}

class UserTypeSelected extends SalesState {
  final int selectedId;
  final String selectedTitle;

  UserTypeSelected({required this.selectedId, required this.selectedTitle});
}

class ClientsLoaded extends SalesState {
  final ClientModel client;
  final bool isLoadingMore;
  final int currentPage;

  ClientsLoaded(
    this.client, {
    this.isLoadingMore = false,
    this.currentPage = 1,
  });

  ClientsLoaded copyWith({
    ClientModel? client,
    bool? isLoadingMore,
    int? currentPage,
  }) {
    return ClientsLoaded(
      client ?? this.client,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class SalesError extends SalesState {
  final String message;
  SalesError(this.message);
}
