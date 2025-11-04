part of 'otk_bloc.dart';

sealed class OtkEvent extends Equatable {
  const OtkEvent();
}

class GetWastePaperListEvent extends OtkEvent {
  final int page;
  final int limit;

  const GetWastePaperListEvent({this.page = 1, this.limit = 30});

  @override
  List<Object?> get props => [page, limit];
}

class CreateWastePaperEvent extends OtkEvent {
  final String carNumber;
  final int driverName;
  final int weightIn;
  final Function()? onSuccess;

  const CreateWastePaperEvent({
    required this.carNumber,
    required this.driverName,
    required this.weightIn,
    this.onSuccess,
  });

  @override
  List<Object?> get props => [carNumber, driverName, weightIn, onSuccess];
}

class UpdateWastePaperEvent extends OtkEvent {
  final int id;
  final int weightOut;
  final int? discountPercent;
  final int? discountWeight;
  final int pricePerKg;
  final String paymentType;
  final String comment;
  final bool isPaid;
  final Function()? onSuccess;

  const UpdateWastePaperEvent({
    required this.id,
    required this.weightOut,
    this.discountPercent,
    this.discountWeight,
    required this.pricePerKg,
    required this.paymentType,
    required this.comment,
    required this.isPaid,
    this.onSuccess,
  });

  @override
  List<Object?> get props => [
    id,
    weightOut,
    discountPercent,
    discountWeight,
    pricePerKg,
    paymentType,
    comment,
    isPaid,
    onSuccess,
  ];
}

class GetCassaListEvent extends OtkEvent {
  const GetCassaListEvent();

  @override
  List<Object?> get props => [];
}

class GetFromModelListEvent extends OtkEvent {
  final Function(List<FromModel>)? onSuccess;
  const GetFromModelListEvent({this.onSuccess});
  @override
  List<Object?> get props => [onSuccess];
}

class CreateCassaEvent extends OtkEvent {
  final String cashType;
  final int amount;
  final int? category;
  final String comment;
  final Function()? onSuccess;

  const CreateCassaEvent({
    required this.cashType,
    required this.amount,
    this.category,
    required this.comment,
    this.onSuccess,
  });

  @override
  List<Object?> get props => [cashType, amount, category, comment, onSuccess];
}

class GetCassaCategoryListEvent extends OtkEvent {
  const GetCassaCategoryListEvent();

  @override
  List<Object?> get props => [];
}

class GetWastePaperFullListEvent extends OtkEvent {
  final int page;
  final int limit;

  const GetWastePaperFullListEvent({this.page = 1, this.limit = 30});

  @override
  List<Object?> get props => [page, limit];
}
