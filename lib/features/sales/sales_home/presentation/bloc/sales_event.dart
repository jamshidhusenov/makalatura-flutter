import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_model.dart';

abstract class SalesEvent {}

class GetSalesEvent extends SalesEvent {
  final String? status;

  GetSalesEvent({this.status});
}

class GetUserTypesEvent extends SalesEvent {}

class CreateSaleEvent extends SalesEvent {
  final int clientId;
  final int userTypeId;
  CreateSaleEvent(this.clientId, this.userTypeId);
}

class UpdateSaleEvent extends SalesEvent {
  final SalesModel sale;
  UpdateSaleEvent(this.sale);
}

class DeleteSaleEvent extends SalesEvent {
  final int id;
  DeleteSaleEvent(this.id);
}

class CompleteSaleEvent extends SalesEvent {
  final int id;
  CompleteSaleEvent(this.id);
}

class GetSaleByIdEvent extends SalesEvent {
  final int id;
  GetSaleByIdEvent(this.id);
}

class CreateOrderItemEvent extends SalesEvent {
  final int productId;
  final int storageItemId;
  final int quantity;
  final int orderId;

  CreateOrderItemEvent({
    required this.productId,
    required this.storageItemId,
    required this.quantity,
    required this.orderId,
  });
}

class GetSaleProductEvent extends SalesEvent {
  final String uniqueCode;
  final String barcode;
  GetSaleProductEvent(this.uniqueCode, this.barcode);
}

class SelectUserTypeEvent extends SalesEvent {
  final int selectedId;
  final String selectedTitle;

  SelectUserTypeEvent({required this.selectedId, required this.selectedTitle});
}

class GetClientsEvent extends SalesEvent {
  final String? phone;
  final int page;

  GetClientsEvent({this.phone, this.page = 1});
}
