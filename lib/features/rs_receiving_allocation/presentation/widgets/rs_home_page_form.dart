import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/common_widgets/common_widgets.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/widgets/rs_home_widget.dart';

class RsAllocationHomePageForm extends StatefulWidget {
  const RsAllocationHomePageForm({super.key});

  @override
  State<RsAllocationHomePageForm> createState() =>
      _RsAllocationHomePageFormState();
}

class _RsAllocationHomePageFormState extends State<RsAllocationHomePageForm> {
  @override
  void initState() {
    context.read<RsAllocationBloc>().add(GetRsAllocationsEvent());
    super.initState();
  }

  // new
  @override
  void didChangeDependencies() {
    context.read<RsAllocationBloc>().add(GetRsAllocationsEvent());
    super.didChangeDependencies();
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
          "Распределение в РЦ",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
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
      body: BlocBuilder<RsAllocationBloc, RsAllocationState>(
        builder: (context, state) {
          return Column(
            children: [
              if (state is RsAllocationLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              else if (state is RsAllocationSuccess)
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      context.read<RsAllocationBloc>().add(
                        GetRsAllocationsEvent(),
                      );
                    },
                    child: state.listRsAllocations.isNotEmpty
                        ? ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: state.listRsAllocations.length,
                            clipBehavior: Clip.antiAlias,
                            itemBuilder: (context, index) {
                              final order = state.listRsAllocations[index];
                              return RsHomeWidget(
                                rsAllocationModel: order,
                                onTap: true,
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return const SizedBox(height: 16);
                                },
                          )
                        : ListView(
                            children: [
                              Column(
                                children: [
                                  SizedBox(height: 100.h),
                                  const SizedBox(
                                    height: 100,
                                    child: Center(
                                      child: Image(
                                        image: AssetImage(
                                          "assets/icons/online_icon.png",
                                        ),
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    "Вы снова онлайн",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black,
                                    ),
                                  ),
                                  const Text(
                                    "Подождите, пока поступят новые заказы.",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                  ),
                )
              else if (state is RsAllocationFailure)
                SizedBox(
                  height: MediaQuery.of(context).size.height - 100,
                  child: Center(child: Text(state.failure.message.toString())),
                )
              else
                const Text("State not found"),
            ],
          );
        },
      ),
    );
  }
}
