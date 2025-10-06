import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/features/account/domain/use_cases/account_use_case.dart';
import 'package:makalatura/features/account/presentation/manager/account_event.dart';
import 'package:makalatura/features/account/presentation/manager/account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final AccountUseCase accountUseCase;

  AccountBloc({required this.accountUseCase}) : super(AccountInitial()) {
    on<GetAccountInfo>((event, emit) async {
      try {
        emit(AccountLoading());
        final result = await accountUseCase.getAccountInfo();

        await result.fold(
          (failure) async {
            if (!emit.isDone) {
              emit(AccountError(failure.message));
            }
          },
          (account) async {
            if (!emit.isDone) {
              emit(AccountLoaded(account));
            }
          },
        );
      } catch (e) {
        if (!emit.isDone) {
          emit(AccountError(e.toString()));
        }
      }
    });

    on<DeleteCard>((event, emit) async {
      try {
        emit(AccountLoading());
        final result = await accountUseCase.deleteCard();

        await result.fold(
          (failure) async {
            if (!emit.isDone) {
              emit(AccountError(failure.message));
            }
          },
          (done) async {
            add(GetAccountInfo());
          },
        );
      } catch (e) {
        if (!emit.isDone) {
          emit(AccountError(e.toString()));
        }
      }
    });

    on<CreateCard>((event, emit) async {
      try {
        final result = await accountUseCase.createCard(
          event.cardNumber,
          event.cardDate,
        );

        await result.fold(
          (failure) async {
            event.onError?.call(failure.message);
          },
          (success) async {
            event.onDone?.call();
          },
        );
      } catch (e) {
        event.onError?.call(e.toString());
        if (!emit.isDone) {
          emit(AccountError(e.toString()));
        }
      }
    });

    on<VerifyCard>((event, emit) async {
      try {
        final result = await accountUseCase.verifyCard(event.smsCode);

        await result.fold(
          (failure) async {
            event.onError?.call(failure.message);
          },
          (success) async {
            event.onDone?.call();
            add(GetAccountInfo());
          },
        );
      } catch (e) {
        event.onError?.call(e.toString());
        if (!emit.isDone) {
          emit(AccountError(e.toString()));
        }
      }
    });
  }
}
