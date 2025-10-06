import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/widgets/store_allocation_widget.dart';
import '../../../../common_widgets/common_widgets.dart';

class StoreAllocationHomePageForm extends StatefulWidget {
  const StoreAllocationHomePageForm({super.key});

  @override
  State<StoreAllocationHomePageForm> createState() =>
      _StoreAllocationHomePageFormState();
}

class _StoreAllocationHomePageFormState
    extends State<StoreAllocationHomePageForm> {
  @override
  void initState() {
    context.read<StoreAllocationBloc>().add(GetStoreAllocationsEvent());
    super.initState();
  }

  @override
  void didChangeDependencies() {
    context.read<StoreAllocationBloc>().add(GetStoreAllocationsEvent());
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
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: const Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage("assets/icons/shopping24x24.png")),
            SizedBox(width: 10),
            Text(
              "Store Allocation",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
          ],
        ),
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: const SizedBox(
            width: 24,
            child: Image(
              image: AssetImage("assets/icons/backSelectPermission.png"),
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: show,
            child: const SizedBox(
              height: 24,
              width: 24,
              child: Image(image: AssetImage("assets/icons/homedrawer.png")),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: BlocBuilder<StoreAllocationBloc, StoreAllocationState>(
        builder: (context, state) {
          return Column(
            children: [
              if (state is StoreAllocationLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              else if (state is StoreAllocationSuccess)
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      context.read<StoreAllocationBloc>().add(
                        GetStoreAllocationsEvent(),
                      );
                    },
                    child: state.listStoreAllocations.isNotEmpty
                        ? ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: state.listStoreAllocations.length,
                            clipBehavior: Clip.antiAlias,
                            itemBuilder: (context, index) {
                              final order = state.listStoreAllocations[index];
                              return StoreAllocationWidget(
                                order: order,
                                bContext: context,
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                                  return const SizedBox(height: 16);
                                },
                          )
                        : ListView(
                            children: [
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
                                            color: AppColors.white,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const SizedBox(height: 30),
                                              Text(
                                                "Вы снова онлайн",
                                                style:
                                                    AppTextStyles.s14cTPfw500,
                                              ),
                                              Text(
                                                "Подождите, пока поступят новые заказы.",
                                                style:
                                                    AppTextStyles.s14cTPfw400,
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
              else if (state is StoreAllocationFailure)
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
