import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/use_cases/store_allocation_use_case.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/widgets/store_allocation_home_page_form.dart';

class StoreAllocationHomePage extends StatefulWidget {
  const StoreAllocationHomePage({super.key});

  @override
  State<StoreAllocationHomePage> createState() =>
      _StoreAllocationHomePageState();
}

class _StoreAllocationHomePageState extends State<StoreAllocationHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          StoreAllocationBloc(locator<StoreAllocationUseCase>()),
      child: const StoreAllocationHomePageForm(),
    );
  }
}
