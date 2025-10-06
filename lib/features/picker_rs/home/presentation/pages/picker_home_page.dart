import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/picker_rs/home/domain/use_cases/orders_use_case.dart';
import 'package:makalatura/features/picker_rs/home/presentation/manager/rs_picker_bloc.dart';
import 'package:makalatura/features/picker_rs/home/presentation/widgets/picker_home_page_form.dart';

class PickerHomePage extends StatefulWidget {
  const PickerHomePage({super.key});

  @override
  State<PickerHomePage> createState() => _PickerHomePageState();
}

class _PickerHomePageState extends State<PickerHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RsPickerBloc(locator<RsPickerUseCase>()),
      child: const PickerHomePageForm(),
    );
  }
}
