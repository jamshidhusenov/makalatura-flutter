part of 'otk_bloc.dart';

sealed class OtkState extends Equatable {
  const OtkState();
}

class OtkInitial extends OtkState {
  @override
  List<Object?> get props => [];
}

class OtkLoading extends OtkState {
  @override
  List<Object?> get props => [];
}

class OtkWastePaperListSuccess extends OtkState {
  final WastePaperResponseModel wastePaperList;

  const OtkWastePaperListSuccess({required this.wastePaperList});

  @override
  List<Object?> get props => [wastePaperList];
}

class OtkWastePaperCreateSuccess extends OtkState {
  const OtkWastePaperCreateSuccess();

  @override
  List<Object?> get props => [];
}

class OtkWastePaperUpdateSuccess extends OtkState {
  const OtkWastePaperUpdateSuccess();

  @override
  List<Object?> get props => [];
}

class OtkCassaListSuccess extends OtkState {
  final List<CassaModel> cassaList;

  const OtkCassaListSuccess({required this.cassaList});

  @override
  List<Object?> get props => [cassaList];
}

class OtkCassaCreateSuccess extends OtkState {
  const OtkCassaCreateSuccess();

  @override
  List<Object?> get props => [];
}

class OtkCassaCategoryListSuccess extends OtkState {
  final List<CassaCategoryModel> categoryList;

  const OtkCassaCategoryListSuccess({required this.categoryList});

  @override
  List<Object?> get props => [categoryList];
}

class OtkWastePaperFullListSuccess extends OtkState {
  final WastePaperFullResponseModel wastePaperFullList;
  final bool isLoadingMore;
  final bool hasMoreData;

  const OtkWastePaperFullListSuccess({
    required this.wastePaperFullList,
    this.isLoadingMore = false,
    this.hasMoreData = true,
  });

  OtkWastePaperFullListSuccess copyWith({
    WastePaperFullResponseModel? wastePaperFullList,
    bool? isLoadingMore,
    bool? hasMoreData,
  }) {
    return OtkWastePaperFullListSuccess(
      wastePaperFullList: wastePaperFullList ?? this.wastePaperFullList,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }

  @override
  List<Object?> get props => [wastePaperFullList, isLoadingMore, hasMoreData];
}

class OtkFailure extends OtkState {
  final String error;

  const OtkFailure(this.error);

  @override
  List<Object?> get props => [error];
}
