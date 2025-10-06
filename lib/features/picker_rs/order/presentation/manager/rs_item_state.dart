part of 'rs_item_bloc.dart';

sealed class RsPickerItemState extends Equatable {}

final class CompletedRs extends RsPickerItemState {
  @override
  List<Object?> get props => [];
}

final class ProductsInitial extends RsPickerItemState {
  @override
  List<Object?> get props => [];
}

final class RsPickerItemLoadingState extends RsPickerItemState {
  @override
  List<Object?> get props => [];
}

final class AllRsPickerItemState extends RsPickerItemState {
  final RsPickerItemModel pickerItemModel;

  AllRsPickerItemState({required this.pickerItemModel});

  @override
  List<Object?> get props => [pickerItemModel];
}

final class RsPickerItemFailure extends RsPickerItemState {
  final Failure failure;

  RsPickerItemFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}


