import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/common_widgets/common_widgets.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/manager/receiving_home_bloc.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/widgets/receiving_home_widget.dart';

class ReceivingHomePageForm extends StatefulWidget {
  const ReceivingHomePageForm({super.key});
  @override
  State<ReceivingHomePageForm> createState() => _ReceivingHomePageFormState();
}

class _ReceivingHomePageFormState extends State<ReceivingHomePageForm> {
  @override
  void initState() {
    context.read<ReceivingHomeBloc>().add(ReceivingWaitEvent());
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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        title: const Text(
          "Приемка РЦ",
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
      body: BlocConsumer<ReceivingHomeBloc, ReceivingHomeState>(
        builder: (BuildContext context, ReceivingHomeState state) {
          return Column(
            children: [
              if (state is ReceivingWaitSuccess)
                Expanded(
                  child: RefreshIndicator(
                    color: const Color(0xffff831b),
                    onRefresh: () async {
                      state.isWait
                          ? context.read<ReceivingHomeBloc>().add(
                              ReceivingWaitEvent(),
                            )
                          : context.read<ReceivingHomeBloc>().add(
                              ReceivingFullEvent(),
                            );
                    },
                    child: state.receivingPurchases.isNotEmpty
                        ? ListView.separated(
                            padding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 16,
                              bottom: 16,
                            ),
                            itemCount: state.receivingPurchases.length,
                            itemBuilder: (context, index) {
                              final order = state.receivingPurchases[index];
                              return ReceivingHomeWidget(
                                order: order,
                                onTap: state.isWait,
                                context: context,
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return const SizedBox(height: 16);
                                },
                          )
                        : ListView(
                            children: [
                              const SizedBox(height: 300),
                              SizedBox(
                                height: 400,
                                child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    Column(
                                      children: [
                                        const SizedBox(height: 45),
                                        Container(
                                          height: 108,
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width -
                                              32,
                                          decoration: BoxDecoration(
                                            color: const Color(0xfff2f2f2),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Column(
                                            children: [
                                              SizedBox(height: 30),
                                              Text(
                                                "Вы снова онлайн",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              Text(
                                                "Подождите, пока поступят новые заказы.",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color(0xff8F8F8F),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                    const Column(
                                      children: [
                                        SizedBox(
                                          height: 100,
                                          child: Center(
                                            child: Image(
                                              image: AssetImage(
                                                "assets/icons/online_icon.png",
                                              ),
                                            ),
                                          ),
                                        ),
                                        Spacer(),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                )
              else if (state is ReceivingWaitLoading)
                const SizedBox(
                  height: 500,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state is ReceivingWaitFailure)
                Expanded(
                  child: RefreshIndicator(
                    color: const Color(0xffff831b),
                    onRefresh: () async {
                      context.read<ReceivingHomeBloc>().add(
                        ReceivingWaitEvent(),
                      );
                    },
                    child: ListView(
                      children: [
                        const SizedBox(height: 400),
                        Center(child: Text(state.failure.message.toString())),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
