import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/domain/use_cases/receiving_purchase_use_case.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/receiving_purchase_form.dart';

class ReceivingPurchasesPage extends StatefulWidget {
  final ReceivingModel order;

  const ReceivingPurchasesPage({super.key, required this.order});

  @override
  State<ReceivingPurchasesPage> createState() => _ReceivingPurchasesPageState();
}

class _ReceivingPurchasesPageState extends State<ReceivingPurchasesPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReceivingPurchaseBloc(
        locator<ReceivingPurchaseUseCase>(),
        widget.order.id.toString(),
      ),
      child: ReceivingPurchasesForm(order: widget.order),
    );
  }
}
