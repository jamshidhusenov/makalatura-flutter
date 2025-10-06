import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:makalatura/features/account/data/remote/models/account_model.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class GetAccountInfo extends AccountEvent {}

class DeleteCard extends AccountEvent {}

class CreateCard extends AccountEvent {
  final int cardNumber;
  final String cardDate;
  final VoidCallback? onDone;
  final Function(String error)? onError;

  const CreateCard({
    required this.cardNumber,
    required this.cardDate,
    this.onDone,
    this.onError,
  });
}

class VerifyCard extends AccountEvent {
  final int smsCode;
  final VoidCallback? onDone;
  final Function(String error)? onError;

  const VerifyCard({required this.smsCode, this.onDone, this.onError});
}

class UpdateAccountInfo extends AccountEvent {
  final AccauntModel account;

  const UpdateAccountInfo(this.account);

  @override
  List<Object?> get props => [account];
}
