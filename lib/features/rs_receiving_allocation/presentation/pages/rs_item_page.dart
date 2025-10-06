import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/di/setup_locator.dart';
import 'package:makalatura/features/rs_receiving_allocation/domain/use_cases/rs_allocation_use_case.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/widgets/rs_item_page_form.dart';

class RsItemPage extends StatefulWidget {
  final String rsId;
  const RsItemPage({super.key, required this.rsId});

  @override
  State<RsItemPage> createState() => _RsItemPageState();
}

class _RsItemPageState extends State<RsItemPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RsAllocationBloc(
        rsAllocationUseCase: locator<RsAllocationUseCase>(),
        rsId: widget.rsId,
      ),
      child: RsItemPageForm(rsId: widget.rsId),
    );
  }
}
