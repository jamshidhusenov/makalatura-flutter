import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/error/failure.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/use_cases/receiving_use_case.dart';

part 'receiving_home_event.dart';

part 'receiving_home_state.dart';

class ReceivingHomeBloc extends Bloc<ReceivingHomeEvent, ReceivingHomeState> {
  final ReceivingUseCase receivingUseCase;

  ReceivingHomeBloc({required this.receivingUseCase})
    : super(ReceivingWaitLoading()) {
    on<ReceivingWaitEvent>((event, emit) async {
      emit(ReceivingWaitLoading());
      final request = await receivingUseCase.getReceivingPurchases("wait");
      request.fold(
        (failure) {
          emit(ReceivingWaitFailure(failure: failure));
        },
        (receivingPurchases) {
          emit(
            ReceivingWaitSuccess(
              isWait: true,
              receivingPurchases: receivingPurchases,
            ),
          );
        },
      );
    });

    on<ReceivingFullEvent>((event, emit) async {
      emit(ReceivingWaitLoading());
      final request = await receivingUseCase.getReceivingPurchases("full");
      request.fold(
        (failure) {
          emit(ReceivingWaitFailure(failure: failure));
        },
        (receivingPurchases) {
          emit(
            ReceivingWaitSuccess(
              isWait: false,
              receivingPurchases: receivingPurchases,
            ),
          );
        },
      );
    });
  }
}
