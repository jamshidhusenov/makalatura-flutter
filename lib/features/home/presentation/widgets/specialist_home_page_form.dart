import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/common_widgets/common_widgets.dart';
import 'package:makalatura/features/home/presentation/widgets/specialist_widget.dart';
import 'package:makalatura/features/home/presentation/widgets/user_bottom_sheet.dart';
import 'package:makalatura/features/picker_rs/home/presentation/manager/rs_picker_bloc.dart';
import 'package:makalatura/features/picker_rs/home/presentation/widgets/rs_picker_widget.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/manager/receiving_home_bloc.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/widgets/receiving_home_widget.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/widgets/rs_home_widget.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/widgets/store_allocation_widget.dart';

class SpecialistHomePageForm extends StatefulWidget {
  const SpecialistHomePageForm({super.key});

  @override
  State<SpecialistHomePageForm> createState() => _SpecialistHomePageFormState();
}

class _SpecialistHomePageFormState extends State<SpecialistHomePageForm> {
  void show() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return const BottomSheetContent();
      },
    );
  }

  Future<dynamic> showUserBottomSheet(BuildContext newContext) {
    return showModalBottomSheet(
      isDismissible: false,
      context: newContext,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      builder: (builder) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return const UserBottomSheet();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(image: AssetImage("assets/icons/shopping24x24.png")),
            const SizedBox(width: 10),
            Text(
              "Товаравед",
              style: AppTextStyles.s24cWfw500.copyWith(fontSize: 20.sp),
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              showUserBottomSheet(context);
            },
            child: const SizedBox(
              height: 24,
              width: 24,
              child: Image(image: AssetImage("assets/icons/homedrawer.png")),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: CustomAccordion(
                items: [
                  CustomAccordionItem(
                    header: const Text(
                      'Распределения в ДС',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange,
                      ),
                    ),
                    leftIcon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.orange,
                    ),
                    headerBackgroundColor: Colors.white,
                    contentBackgroundColor: AppColors.background,
                    borderColor: Colors.grey.shade300,
                    onOpen: () {
                      context.read<StoreAllocationBloc>().add(
                        GetStoreAllocationsEvent(),
                      );
                    },
                    content: const StorageAllocation(),
                  ),

                  CustomAccordionItem(
                    header: const Text(
                      'Сборка Заказов в РЦ',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange,
                      ),
                    ),
                    leftIcon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.orange,
                    ),
                    headerBackgroundColor: Colors.white,
                    contentBackgroundColor: AppColors.background,
                    borderColor: Colors.grey.shade300,
                    onOpen: () {
                      context.read<RsPickerBloc>().add(PickerWaitEvent());
                    },
                    content: const RsPicker(),
                  ),
                  CustomAccordionItem(
                    header: const Text(
                      'Распределения в РЦ',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange,
                      ),
                    ),
                    leftIcon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.orange,
                    ),
                    headerBackgroundColor: Colors.white,
                    contentBackgroundColor: AppColors.background,
                    borderColor: Colors.grey.shade300,
                    onOpen: () {
                      context.read<RsAllocationBloc>().add(
                        GetRsAllocationsEvent(),
                      );
                    },
                    content: const RsAllocation(),
                  ),
                  CustomAccordionItem(
                    header: const Text(
                      'Приемка Заказов в РЦ',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange,
                      ),
                    ),
                    leftIcon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.orange,
                    ),
                    headerBackgroundColor: Colors.white,
                    contentBackgroundColor: AppColors.background,
                    borderColor: Colors.grey.shade300,
                    onOpen: () {
                      context.read<ReceivingHomeBloc>().add(
                        ReceivingWaitEvent(),
                      );
                    },
                    content: const RsPiryomka(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StorageAllocation extends StatelessWidget {
  const StorageAllocation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoreAllocationBloc, StoreAllocationState>(
      builder: (context, state) {
        if (state is StoreAllocationLoading) {
          return SizedBox(
            height: 120.h,
            width: double.infinity,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is StoreAllocationSuccess) {
          return state.listStoreAllocations.isNotEmpty
              ? SizedBox(
                  height: min(500.h, state.listStoreAllocations.length * 120.h),
                  width: double.infinity,
                  child: ListView.separated(
                    itemCount: state.listStoreAllocations.length,
                    clipBehavior: Clip.antiAlias,
                    itemBuilder: (context, index) {
                      final order = state.listStoreAllocations[index];
                      return StoreAllocationWidget(
                        bContext: context,
                        order: order,
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(height: 16);
                    },
                  ),
                )
              : Container(
                  height: 120.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),
                      Text("Вы снова онлайн", style: AppTextStyles.s14cTPfw500),
                      Text(
                        "Подождите, пока поступят новые заказы.",
                        style: AppTextStyles.s14cTPfw400,
                      ),
                    ],
                  ),
                );
        } else if (state is StoreAllocationFailure) {
          return EmptyList(title: state.failure.message, subtitle: '');
        }
        return Container(
          height: 120.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text("State not Found", style: AppTextStyles.s14cTPfw500),
              Text(
                "Подождите, пока поступят новые заказы.",
                style: AppTextStyles.s14cTPfw400,
              ),
            ],
          ),
        );
      },
    );
  }
}

class EmptyList extends StatelessWidget {
  final String? title;
  final String? subtitle;
  const EmptyList({super.key, this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10.h,
        children: [
          Image.asset("assets/image/online.png", height: 50),
          Column(
            children: [
              Text(
                title ?? "Вы снова онлайн",
                style: AppTextStyles.s14cTPfw500,
              ),
              Text(
                subtitle ?? "Подождите, пока поступят новые заказы.",
                style: AppTextStyles.s14cTPfw400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RsAllocation extends StatelessWidget {
  const RsAllocation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RsAllocationBloc, RsAllocationState>(
      builder: (context, state) {
        if (state is RsAllocationLoading) {
          return SizedBox(
            height: 120.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is RsAllocationSuccess) {
          return state.listRsAllocations.isNotEmpty
              ? SizedBox(
                  height: min(500.h, state.listRsAllocations.length * 120.h),
                  child: ListView.separated(
                    physics: const ClampingScrollPhysics(),
                    itemCount: state.listRsAllocations.length,
                    clipBehavior: Clip.antiAlias,
                    itemBuilder: (context, index) {
                      final order = state.listRsAllocations[index];
                      return RsHomeWidget(
                        rsAllocationModel: order,
                        onTap: true,
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(height: 8);
                    },
                  ),
                )
              : const EmptyList();
        } else if (state is RsAllocationFailure) {
          return EmptyList(title: state.failure.message, subtitle: '');
        }
        return const EmptyList();
      },
    );
  }
}

class RsPiryomka extends StatelessWidget {
  const RsPiryomka({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReceivingHomeBloc, ReceivingHomeState>(
      builder: (context, state) {
        if (state is ReceivingWaitLoading) {
          return SizedBox(
            height: 120.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is ReceivingWaitSuccess) {
          return state.receivingPurchases.isNotEmpty
              ? SizedBox(
                  height: min(500.h, state.receivingPurchases.length * 120.h),
                  width: double.infinity,
                  child: ListView.separated(
                    itemCount: state.receivingPurchases.length,
                    itemBuilder: (context, index) {
                      final order = state.receivingPurchases[index];
                      return ReceivingHomeWidget(
                        order: order,
                        onTap: state.isWait,
                        context: context,
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(height: 8);
                    },
                  ),
                )
              : const EmptyList();
        } else if (state is ReceivingWaitFailure) {
          return EmptyList(title: state.failure.message, subtitle: '');
        }
        return const EmptyList();
      },
    );
  }
}

class RsPicker extends StatelessWidget {
  const RsPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RsPickerBloc, RsPickerState>(
      builder: (context, state) {
        if (state is RsPickerWaitLoading) {
          return SizedBox(
            height: 120.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is RsPickerWaitSuccess) {
          return state.pickers.isNotEmpty
              ? SizedBox(
                  height: min(500.h, state.pickers.length * 120.h),
                  width: double.infinity,
                  child: ListView.separated(
                    itemCount: state.pickers.length,
                    itemBuilder: (context, index) {
                      final order = state.pickers[index];
                      return RsSborkaWidget(order: order);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(height: 8);
                    },
                  ),
                )
              : const EmptyList();
        } else if (state is RsPickerWaitFailure) {
          return EmptyList(title: state.failure.message, subtitle: '');
        }
        return const EmptyList();
      },
    );
  }
}
