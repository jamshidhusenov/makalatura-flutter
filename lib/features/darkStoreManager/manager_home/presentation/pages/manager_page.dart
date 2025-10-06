import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/domain/use_cases/manager_use_case.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/presentation/manager/manager_bloc.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/presentation/widgets/manager_page_form.dart';

class ManagerPage extends StatelessWidget {
  const ManagerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ManagerBloc(locator<StoreManagerUseCase>()),
      child: const StoreManagerForm(),
    );
  }
}
