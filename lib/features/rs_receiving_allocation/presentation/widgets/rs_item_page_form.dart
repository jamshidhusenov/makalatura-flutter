import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/constants/colors.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/manager/rs_allocation_bloc.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/widgets/rs_item_widget.dart';

class RsItemPageForm extends StatefulWidget {
  final String rsId;
  const RsItemPageForm({super.key, required this.rsId});

  @override
  State<RsItemPageForm> createState() => _RsItemPageFormState();
}

class _RsItemPageFormState extends State<RsItemPageForm> with RouteAware {
  TextEditingController idController = TextEditingController();

  bool hasBarcode = false;
  bool hasUnique = false;

  bool completeStorage = false;

  int itemNumber = 0;
  int? checkIndex;

  Timer? _debounceTimer;
  final FocusNode _focusNode = FocusNode();

  String? selectedItem;

  @override
  void initState() {
    context.read<RsAllocationBloc>().add(GetRsItemEvent(itemId: widget.rsId));

    super.initState();
  }

  @override
  void didPopNext() {
    context.read<RsAllocationBloc>().add(GetRsItemEvent(itemId: widget.rsId));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: 200,
            color: Colors.red,
            child: const Center(
              child: Text(
                'Welcome to our app!',
                style: TextStyle(fontSize: 24),
              ),
            ),
          );
        },
      );
    });
  }

  final ScrollController _scrollController = ScrollController();

  void scrollToIndex(int index) {
    if (index < 0) return;

    final double itemHeight = 200.h; // Approximate height of each item
    const double separatorHeight = 16.0; // Height of separator

    final double targetPosition = index * (itemHeight + separatorHeight);

    _scrollController.animateTo(
      targetPosition,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _handleItemNumber(int number, int ncheckIndex) {
    setState(() {
      itemNumber = number;
      checkIndex = ncheckIndex;
    });
  }

  void _handleDoubleTapNumber(int number, int ncheckIndex) {
    setState(() {
      itemNumber = number;
      checkIndex = ncheckIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<RsAllocationBloc, RsAllocationState>(
        builder: (BuildContext context, RsAllocationState state) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state is RsReceivingItemSuccess)
                  Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(
                                  0xffA6B6C8,
                                ).withValues(alpha: 0.24),
                                width: 0.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xff7090B0,
                                  ).withValues(alpha: 0.08),
                                  offset: const Offset(0, 8),
                                  blurRadius: 16,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(10.w),
                            child: Column(
                              spacing: 10.w,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Номер заказа : ${state.rsReceivingModel.purchase}",
                                        maxLines: 1,
                                        style: AppTextStyles.s12cPfw600,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          maxLines: 1,
                                          "${DateTimeService.formatDayTime(state.rsReceivingModel.supplyDueDate)} ",
                                          style: AppTextStyles.s12cTPfw600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: const Color(0xffDADADA),
                                            width: 1,
                                          ),
                                          color: const Color(0xffF2F2F2),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${state.rsReceivingModel.receivingItems!.length} ${getTovarString(state.rsReceivingModel.receivingItems!.length)}",
                                            style: AppTextStyles.s12cTSfw500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        state.rsReceivingModel.supplier ??
                                            "Null",
                                        maxLines: 1,
                                        style: AppTextStyles.s12cPfw600,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        width: 79,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: const Color(0xffDADADA),
                                            width: 1,
                                          ),
                                          color: const Color(0xffF2F2F2),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${state.rsReceivingModel.receivingItems!.length - state.rsReceivingModel.receivingItems!.where((e) => e.storageName != null).length} ${getTovarString(state.rsReceivingModel.receivingItems!.length - state.rsReceivingModel.receivingItems!.where((e) => e.count == e.verifiedCount).length)}",
                                            style: AppTextStyles.s12cPfw500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                state.rsReceivingModel.parent != null
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 5,
                                            child: Text(
                                              "Дог : ${state.rsReceivingModel.parent}",
                                              maxLines: 1,
                                              style: AppTextStyles.s12cTPfw500,
                                            ),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Text(
                                              DateTimeService.formatDay(
                                                state
                                                    .rsReceivingModel
                                                    .parentContractDate,
                                              ),
                                              maxLines: 1,
                                              style: AppTextStyles.s12cTPfw600,
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Container(
                                              width: 79,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: const Color(
                                                    0xffDADADA,
                                                  ),
                                                  width: 1,
                                                ),
                                                color: const Color(0xffF2F2F2),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "${state.rsReceivingModel.receivingItems!.where((e) => e.storageName != null).length} ${getTovarString(state.rsReceivingModel.receivingItems!.where((e) => e.count == e.verifiedCount).length)}",
                                                  style: AppTextStyles
                                                      .s12cTgreenfw400,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : const SizedBox(),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 9,
                          child: RefreshIndicator(
                            color: const Color(0xffff831b),
                            onRefresh: () async {
                              context.read<RsAllocationBloc>().add(
                                GetRsItemEvent(itemId: widget.rsId),
                              );
                            },
                            child: Stack(
                              children: [
                                Opacity(
                                  opacity: 0,
                                  child: TextField(
                                    focusNode: _focusNode,
                                    autofocus: true,
                                    showCursor: false,
                                    enableSuggestions: false,
                                    autocorrect: false,
                                    keyboardType: TextInputType.none,
                                    onChanged: (value) async {
                                      _debounceTimer?.cancel();

                                      _debounceTimer = Timer(
                                        const Duration(milliseconds: 200),
                                        () async {
                                          LoggerService.d(value.trim());
                                          idController.clear();

                                          if (value.startsWith('26')) {
                                            value = value.substring(0, 7);
                                          }

                                          if (checkIndex != null) {
                                            if (itemNumber ==
                                                state
                                                    .rsReceivingModel
                                                    .receivingItems![checkIndex!]
                                                    .count) {
                                              context.read<RsAllocationBloc>().add(
                                                GetBarcodeEvent(
                                                  uniqueCode: value.trim(),
                                                  lotNumber: state
                                                      .rsReceivingModel
                                                      .receivingItems![checkIndex!]
                                                      .lotNumber!,
                                                  productId: state
                                                      .rsReceivingModel
                                                      .receivingItems![checkIndex!]
                                                      .product!
                                                      .id!,
                                                ),
                                              );
                                            } else if (itemNumber != 0) {
                                              for (
                                                int i = 0;
                                                i <
                                                    state
                                                        .rsReceivingModel
                                                        .receivingItems!
                                                        .length;
                                                i++
                                              ) {
                                                if (value.trim() ==
                                                    state
                                                        .rsReceivingModel
                                                        .receivingItems![i]
                                                        .product!
                                                        .barcode) {
                                                  setState(() {
                                                    itemNumber++;
                                                  });
                                                  break;
                                                }
                                              }
                                            }
                                          } else {
                                            bool found = false;
                                            for (
                                              int i = 0;
                                              i <
                                                  state
                                                      .rsReceivingModel
                                                      .receivingItems!
                                                      .length;
                                              i++
                                            ) {
                                              if (value.trim() ==
                                                      state
                                                          .rsReceivingModel
                                                          .receivingItems![i]
                                                          .product!
                                                          .barcode &&
                                                  state
                                                          .rsReceivingModel
                                                          .receivingItems![i]
                                                          .storageName ==
                                                      null) {
                                                found = true;
                                                setState(() {
                                                  itemNumber = 1;
                                                  checkIndex = i;
                                                });
                                                scrollToIndex(checkIndex!);
                                                break;
                                              } else {
                                                showToast("Mavjud tovar");
                                              }
                                            }

                                            if (!found) {
                                              showToast("Barcode not found");
                                            }
                                          }

                                          _focusNode.requestFocus();
                                        },
                                      );
                                    },
                                    cursorColor: Colors.black,
                                    decoration: const InputDecoration(
                                      focusedBorder: InputBorder.none,
                                      border: InputBorder.none,
                                      hintText: "",
                                      hintStyle: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffA3A3A3),
                                      ),
                                    ),
                                    controller: idController,
                                  ),
                                ),
                                Column(
                                  children: [
                                    if (state
                                        .rsReceivingModel
                                        .receivingItems!
                                        .isNotEmpty)
                                      Expanded(
                                        child: ListView.separated(
                                          controller: _scrollController,
                                          padding: const EdgeInsets.only(
                                            right: 16,
                                            left: 16,
                                            top: 16,
                                            bottom: 0,
                                          ),
                                          itemCount: state
                                              .rsReceivingModel
                                              .receivingItems!
                                              .length,
                                          itemBuilder: (context, index) {
                                            final order = state
                                                .rsReceivingModel
                                                .receivingItems![index];
                                            return RsItemWidget(
                                              item: order,
                                              storageName: state.storageName,
                                              index: index,
                                              checkIndex: checkIndex ?? 1000,
                                              hasBarcode: state.hasBarcode,
                                              hasUnique: state.hasUniqueCode,
                                              itemNumber: itemNumber,
                                              onTap: _handleItemNumber,
                                              onDoubleTap:
                                                  _handleDoubleTapNumber,
                                              onYacheykaTap: (str) {
                                                context.read<RsAllocationBloc>().add(
                                                  GetBarcodeEvent(
                                                    uniqueCode: str.trim(),
                                                    lotNumber: state
                                                        .rsReceivingModel
                                                        .receivingItems![checkIndex!]
                                                        .lotNumber!,
                                                    productId: state
                                                        .rsReceivingModel
                                                        .receivingItems![checkIndex!]
                                                        .product!
                                                        .id!,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          separatorBuilder:
                                              (
                                                BuildContext context,
                                                int index,
                                              ) {
                                                return const SizedBox(
                                                  height: 16,
                                                );
                                              },
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (state is RsAllocationLoading)
                  const Expanded(
                    child: SizedBox(
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (state is CompleteRsItemState)
                  Expanded(
                    child: Column(
                      children: [
                        const Spacer(),
                        const Image(
                          image: AssetImage("assets/icons/Successicon.png"),
                        ),
                        Text(
                          "Заказ “${widget.rsId}” принят!",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const Text(
                          "Заказ было успешно принято",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff8F8F8F),
                          ),
                        ),
                        const Spacer(),
                        CupertinoButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0xffff821a), Color(0xffff3300)],
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Завершить",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  fontFamily: "Sans",
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (state is RsAllocationFailure)
                  Expanded(
                    child: Stack(
                      children: [
                        SingleChildScrollView(
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                state.failure.message,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 16,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: CupertinoButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                context.read<RsAllocationBloc>().add(
                                  GetRsItemEvent(itemId: widget.rsId),
                                );
                              },
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  gradient: AppColors.buttonGradient,
                                ),
                                child: const Center(
                                  child: Text(
                                    "Перезагрузка",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      fontFamily: "Sans",
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const Text("State not found"),
              ],
            ),
          );
        },
        listener: (context, state) {
          if (state is RsReceivingItemSuccess) {
            if (checkIndex != null) {
              if (itemNumber ==
                      state
                          .rsReceivingModel
                          .receivingItems![checkIndex!]
                          .count &&
                  state.storageName != null) {
                context.read<RsAllocationBloc>().add(
                  PostRsItemEvent(
                    receivingItem:
                        state.rsReceivingModel.receivingItems![checkIndex!],
                  ),
                );

                setState(() {
                  itemNumber = 0;
                  checkIndex = null;
                });
              }
            }
          } else if (state is CompleteRsItemState) {
            // Future.delayed(const Duration(seconds: 3)).then((_) {
            //   Navigator.of(context).pop();
            // });
          }
        },
      ),
    );
  }
}
