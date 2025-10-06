import 'package:equatable/equatable.dart';
import 'package:makalatura/features/account/data/remote/models/account_model.dart';

abstract class AccountState extends Equatable {
  const AccountState();

  @override
  List<Object?> get props => [];
}

class AccountInitial extends AccountState {}

class AccountLoading extends AccountState {}

class AccountLoaded extends AccountState {
  final AccauntModel account;

  const AccountLoaded(this.account);

  @override
  List<Object?> get props => [account];
}

class AccountError extends AccountState {
  final String message;

  const AccountError(this.message);

  @override
  List<Object?> get props => [message];
}
