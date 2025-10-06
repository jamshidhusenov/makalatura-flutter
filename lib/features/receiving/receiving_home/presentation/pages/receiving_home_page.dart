import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/use_cases/receiving_use_case.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/manager/receiving_home_bloc.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/widgets/receiving_home_page_form.dart';

class ReceivingHomePage extends StatefulWidget {
  const ReceivingHomePage({super.key});

  @override
  State<ReceivingHomePage> createState() => _ReceivingHomePageState();
}

class _ReceivingHomePageState extends State<ReceivingHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ReceivingHomeBloc(receivingUseCase: locator<ReceivingUseCase>()),
      child: const ReceivingHomePageForm(),
    );
  }
}
