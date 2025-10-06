part of 'rs_allocation_bloc.dart';

sealed class RsAllocationState extends Equatable {}

final class RsAllocationLoading extends RsAllocationState {
  @override
  List<Object?> get props => [];
}

final class CompleteRsItemState extends RsAllocationState {
  @override
  List<Object?> get props => [];
}

final class BeforeCompleteRsItemState extends RsAllocationState {
  @override
  List<Object?> get props => [];
}

// final class RsItemSuccess extends RsAllocationState {
//   final Rs RsItemModel;

//   RsItemSuccess({required this.RsItemModel});
//   @override
//   List<Object?> get props => [RsItemModel];
// }

final class RsAllocationSuccess extends RsAllocationState {
  final List<RsAllocationModel> listRsAllocations;

  RsAllocationSuccess({required this.listRsAllocations});

  @override
  List<Object?> get props => [listRsAllocations];
}

final class RsReceivingItemSuccess extends RsAllocationState {
  final String? storageName;
  final String? errorText;
  final bool barcodeNotFound;
  final bool hasBarcode;
  final bool hasUniqueCode;
  final RsReceivingModel rsReceivingModel;

  RsReceivingItemSuccess({
    required this.rsReceivingModel,
    this.storageName,
    this.errorText,
    this.barcodeNotFound = false,
    this.hasBarcode = false,
    this.hasUniqueCode = false,
  });

  @override
  List<Object?> get props => [rsReceivingModel, storageName, barcodeNotFound];

  RsReceivingItemSuccess copyWith({
    RsReceivingModel? rsReceivingModel,
    String? storageName,
    String? errorText,
    bool barcodeNotFound = false,
    bool hasBarcode = false,
    bool hasUniqueCode = false,
  }) {
    return RsReceivingItemSuccess(
      rsReceivingModel: rsReceivingModel ?? this.rsReceivingModel,
      storageName: storageName ?? this.storageName,
      errorText: errorText ?? this.errorText,
      barcodeNotFound: barcodeNotFound,
      hasBarcode: hasBarcode,
      hasUniqueCode: hasUniqueCode,
    );
  }
}

final class RsAllocationFailure extends RsAllocationState {
  final Failure failure;

  RsAllocationFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
