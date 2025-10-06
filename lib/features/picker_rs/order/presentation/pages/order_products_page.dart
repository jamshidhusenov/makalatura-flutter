import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/picker_rs/order/domain/use_cases/order_products_use_case.dart';
import 'package:makalatura/features/picker_rs/order/presentation/manager/rs_item_bloc.dart';
import 'package:makalatura/features/picker_rs/order/presentation/widgets/rs_order_products_form.dart';

class RsPickerItemPage extends StatefulWidget {
  final String id;
  const RsPickerItemPage({super.key, required this.id});
  @override
  State<RsPickerItemPage> createState() => _RsPickerItemPageState();
}

class _RsPickerItemPageState extends State<RsPickerItemPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RsPickerItemBloc(
        locator<RsPickerItemUseCase>(),
        widget.id.toString(),
      ),
      child: const RsPickerItemPageForm(),
    );
  }
}
