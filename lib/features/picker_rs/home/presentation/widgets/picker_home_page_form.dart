import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/common_widgets/common_widgets.dart';
import 'package:makalatura/features/home/presentation/widgets/specialist_home_page_form.dart';
import 'package:makalatura/features/picker_rs/home/presentation/manager/rs_picker_bloc.dart';
import 'package:makalatura/features/picker_rs/home/presentation/widgets/rs_picker_widget.dart';

class PickerHomePageForm extends StatefulWidget {
  const PickerHomePageForm({super.key});

  @override
  State<PickerHomePageForm> createState() => _PickerHomePageFormState();
}

class _PickerHomePageFormState extends State<PickerHomePageForm> {
  @override
  void initState() {
    context.read<RsPickerBloc>().add(PickerWaitEvent());

    super.initState();
  }

  void show() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return const BottomSheetContent();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        title: const Text(
          "Сборка в РЦ",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),

        // leading: GestureDetector(
        //   onTap: () {
        //     Navigator.of(context).pop();
        //   },
        //   child: const SizedBox(
        //     width: 24,
        //     child: Image(
        //       image: AssetImage("assets/icons/backSelectPermission.png"),
        //     ),
        //   ),
        // ),
      ),
      backgroundColor: AppColors.white,
      body: BlocBuilder<RsPickerBloc, RsPickerState>(
        builder: (BuildContext context, RsPickerState state) {
          return Column(
            children: [
              if (state is RsPickerWaitLoading)
                const Center(child: CircularProgressIndicator())
              else if (state is RsPickerWaitSuccess)
                state.pickers.isNotEmpty
                    ? Expanded(
                        child: RefreshIndicator(
                          color: const Color(0xffff831b),
                          onRefresh: () async {
                            context.read<RsPickerBloc>().add(PickerWaitEvent());
                          },
                          child: ListView.separated(
                            itemCount: state.pickers.length,
                            itemBuilder: (context, index) {
                              final order = state.pickers[index];
                              return RsSborkaWidget(order: order);
                            },
                            padding: const EdgeInsets.all(16),
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return const SizedBox(height: 8);
                                },
                          ),
                        ),
                      )
                    : Expanded(
                        child: RefreshIndicator(
                          color: const Color(0xffff831b),
                          onRefresh: () async {
                            context.read<RsPickerBloc>().add(PickerWaitEvent());
                          },
                          child: ListView(children: const [EmptyList()]),
                        ),
                      )
              else if (state is RsPickerWaitFailure)
                Expanded(
                  child: RefreshIndicator(
                    color: const Color(0xffff831b),
                    onRefresh: () async {
                      context.read<RsPickerBloc>().add(PickerWaitEvent());
                    },
                    child: Center(
                      child: ListView(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 3,
                          ),
                          Center(child: Text(state.failure.message.toString())),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
