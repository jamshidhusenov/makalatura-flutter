import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/account/domain/use_cases/account_use_case.dart';
import 'package:makalatura/features/account/presentation/manager/account_bloc.dart';
import 'package:makalatura/features/account/presentation/widgets/account_page_form.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AccountBloc(accountUseCase: locator<AccountUseCase>()),
      child: const AccountPageForm(),
    );
  }
}
