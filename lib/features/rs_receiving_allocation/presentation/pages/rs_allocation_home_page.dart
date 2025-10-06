import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/use_cases/rs_allocation_use_case.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/widgets/rs_home_page_form.dart';

class RsAllocationHomePage extends StatefulWidget {
  const RsAllocationHomePage({super.key});

  @override
  State<RsAllocationHomePage> createState() => _RsAllocationHomePageState();
}

class _RsAllocationHomePageState extends State<RsAllocationHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          RsAllocationBloc(rsAllocationUseCase: locator<RsAllocationUseCase>()),
      child: const RsAllocationHomePageForm(),
    );
  }
}
