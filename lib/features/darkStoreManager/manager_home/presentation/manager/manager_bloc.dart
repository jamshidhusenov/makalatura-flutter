import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/data/remote/models/manager_model.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/domain/use_cases/manager_use_case.dart';

part 'manager_event.dart';

part 'manager_state.dart';

class ManagerBloc extends Bloc<ManagerEvent, ManagerState> {
  final StoreManagerUseCase storeManagerUseCase;

  ManagerBloc(this.storeManagerUseCase) : super(ManagerLoadingState()) {
    on<GetManagerData>((event, emit) async {
      emit(ManagerLoadingState());
      final request = await storeManagerUseCase.getManagerData();
      request.fold(
        (failure) {
          emit(ManagerDataFailure(failure: failure));
        },
        (data) {
          emit(ManagerDataSuccessState(storeManagerData: data));
        },
      );
    });
  }
}
