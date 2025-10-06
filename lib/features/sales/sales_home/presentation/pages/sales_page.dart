import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/sales/sales_home/domain/usecases/sales_usecase.dart';
import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_bloc.dart';
import 'package:makalatura/features/sales/sales_home/presentation/pages/sales_page_form.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SalesBloc(salesUseCase: locator<SalesUseCase>()),
      child: const SalesPageForm(),
    );
  }
}
