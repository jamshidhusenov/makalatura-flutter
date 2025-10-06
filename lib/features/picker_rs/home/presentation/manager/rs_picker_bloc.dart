import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/rs_order_model.dart';
import 'package:makalatura/features/picker_rs/home/domain/use_cases/orders_use_case.dart';

part 'rs_picker_event.dart';
part 'rs_picker_state.dart';

class RsPickerBloc extends Bloc<RsPickerEvent, RsPickerState> {
  final RsPickerUseCase ordersUseCase;

  RsPickerBloc(this.ordersUseCase) : super(RsPickerWaitLoading()) {
    on<PickerWaitEvent>((event, emit) async {
      emit(RsPickerWaitLoading());
      final request = await ordersUseCase.getRsPickers();
      request.fold(
        (failure) {
          emit(RsPickerWaitFailure(failure: failure));
        },
        (pickersList) {
          emit(RsPickerWaitSuccess(pickers: pickersList));
        },
      );
    });
  }
}
