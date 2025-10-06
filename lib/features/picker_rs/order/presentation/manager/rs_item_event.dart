part of 'rs_item_bloc.dart';

sealed class RsPickerItemEvent extends Equatable {}

class ListRsPickerItemEvent extends RsPickerItemEvent {
  @override
  List<Object?> get props => [];
}

class CompleteRs extends RsPickerItemEvent {
  final RsPickerItemModel orderProducts;

  CompleteRs({
    required this.orderProducts,
  });

  @override
  List<Object?> get props => [orderProducts];
}

class CheckRsPickerItemEvent extends RsPickerItemEvent {
 final String productId;
 final String allocationId;
  final int verifiedCount;
  final String lotNumber;

  CheckRsPickerItemEvent({
    required this.productId,
    required this.allocationId,
    required this.verifiedCount,
    required this.lotNumber,
  });
  @override
  List<Object?> get props => [];
}
