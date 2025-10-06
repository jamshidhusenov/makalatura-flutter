import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/domain/use_cases/store_allocation_use_case.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/widgets/store_item_page_form.dart';

class StoreItemPage extends StatefulWidget {
  final StoreAllocationModel order;
  const StoreItemPage({super.key, required this.order});

  @override
  State<StoreItemPage> createState() => _StoreItemPageState();
}

class _StoreItemPageState extends State<StoreItemPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          StoreAllocationBloc(locator<StoreAllocationUseCase>()),
      child: StoreItemPageForm(order: widget.order),
    );
  }
}
