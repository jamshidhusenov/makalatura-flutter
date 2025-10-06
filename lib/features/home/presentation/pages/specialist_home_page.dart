import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/home/presentation/widgets/specialist_home_page_form.dart';
import 'package:makalatura/features/picker_rs/home/domain/use_cases/orders_use_case.dart';
import 'package:makalatura/features/picker_rs/home/presentation/manager/rs_picker_bloc.dart';
import 'package:makalatura/features/receiving/receiving_home/domain/use_cases/receiving_use_case.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/manager/receiving_home_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/use_cases/rs_allocation_use_case.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/use_cases/store_allocation_use_case.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';

class SpecialistHomePage extends StatelessWidget {
  const SpecialistHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              StoreAllocationBloc(locator<StoreAllocationUseCase>()),
        ),

        BlocProvider(
          create: (context) => RsAllocationBloc(
            rsAllocationUseCase: locator<RsAllocationUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) =>
              ReceivingHomeBloc(receivingUseCase: locator<ReceivingUseCase>()),
        ),
        BlocProvider(
          create: (context) => RsPickerBloc(locator<RsPickerUseCase>()),
        ),

        // DsPryomkaHomeBloc
      ],
      child: const SpecialistHomePageForm(),
    );
  }
}
