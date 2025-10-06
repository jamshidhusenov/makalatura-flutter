import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/manager/store_allocation_bloc.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/widgets/store_item_widget.dart';

class StoreItemPageForm extends StatefulWidget {
  final StoreAllocationModel order;
  const StoreItemPageForm({super.key, required this.order});

  @override
  State<StoreItemPageForm> createState() => _StoreItemPageFormState();
}

class _StoreItemPageFormState extends State<StoreItemPageForm> {
  bool hasUnique = false;
  bool hasBarcode = false;
  bool completeStorage = false;
  int itemNumber = 0;
  Timer? _debounceTimer;
  TextEditingController idController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void showToast(String text) {
    Fluttertoast.showToast(
      msg: text,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 2,
      backgroundColor: AppColors.red,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  void initState() {
    context.read<StoreAllocationBloc>().add(
      GetStoreItemEvent(itemId: widget.order.id.toString()),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: BlocConsumer<StoreAllocationBloc, StoreAllocationState>(
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: [
                if (state is StoreAllocationLoading)
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Color(0xffff831b),
                      ),
                    ),
                  )
                else if (state is StoreItemSuccess)
                  Expanded(
                    child: RefreshIndicator(
                      color: const Color(0xffff831b),
                      onRefresh: () async {
                        context.read<StoreAllocationBloc>().add(
                          GetStoreItemEvent(itemId: widget.order.id.toString()),
                        );
                      },
                      child:
                          (state.storeItemModel.stockStorageInputAllocation !=
                              [])
                          ? Stack(
                              children: [
                                if (state
                                        .storeItemModel
                                        .stockStorageInputAllocation
                                        ?.first
                                        .status !=
                                    "success")
                                  Opacity(
                                    opacity: 0.8,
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

                                            if (value[0] == '2') {
                                              value = value.substring(0, 7);
                                            }

                                            if (hasUnique) {
                                              LoggerService.d(value.trim());
                                              LoggerService.d(
                                                state
                                                    .storeItemModel
                                                    .stockStorageInputAllocation!
                                                    .first
                                                    .product!
                                                    .barcode
                                                    .toString(),
                                              );
                                              if (value.trim() ==
                                                  state
                                                      .storeItemModel
                                                      .stockStorageInputAllocation
                                                      ?.first
                                                      .product
                                                      ?.barcode
                                                      .toString()) {
                                                setState(() {
                                                  itemNumber++;
                                                });

                                                if (itemNumber ==
                                                    state
                                                        .storeItemModel
                                                        .stockStorageInputAllocation
                                                        ?.first
                                                        .allocatedQuantity) {
                                                  context
                                                      .read<
                                                        StoreAllocationBloc
                                                      >()
                                                      .add(
                                                        CheckStorageItemEvent(
                                                          itemId: widget
                                                              .order
                                                              .id
                                                              .toString(),
                                                          item: state
                                                              .storeItemModel
                                                              .stockStorageInputAllocation!
                                                              .first,
                                                        ),
                                                      );
                                                  setState(() {
                                                    hasBarcode = false;
                                                    hasUnique = false;
                                                    itemNumber = 0;
                                                  });
                                                }
                                              } else {
                                                showToast("Barcode error");
                                              }
                                            } else {
                                              LoggerService.d(
                                                state
                                                    .storeItemModel
                                                    .stockStorageInputAllocation!
                                                    .first
                                                    .uniqueCode!
                                                    .toString(),
                                              );
                                              LoggerService.d(value.trim());
                                              if (value.trim() ==
                                                  state
                                                      .storeItemModel
                                                      .stockStorageInputAllocation
                                                      ?.first
                                                      .uniqueCode
                                                      .toString()) {
                                                setState(() {
                                                  hasUnique = true;
                                                });
                                              } else {
                                                showToast("Unique code error");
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
                                if (state
                                    .storeItemModel
                                    .stockStorageInputAllocation!
                                    .isNotEmpty)
                                  Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
                                        padding: const EdgeInsets.all(16),
                                        child: Column(
                                          spacing: 16.w,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    "Номер заказа : ${widget.order.id}",
                                                    maxLines: 1,
                                                    style: AppTextStyles
                                                        .s12cPfw600,
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Text(
                                                    DateTimeService.formatDayTime(
                                                      widget
                                                          .order
                                                          .supplyDueDate,
                                                    ),
                                                    style: AppTextStyles
                                                        .s12cTPfw500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              spacing: 16.w,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    width: 79,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: const Color(
                                                          0xffDADADA,
                                                        ),
                                                        width: 1,
                                                      ),
                                                      color: const Color(
                                                        0xffF2F2F2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "${state.storeItemModel.stockStorageInputAllocation!.length} ${getTovarString(state.storeItemModel.stockStorageInputAllocation!.length)}",
                                                        style: AppTextStyles
                                                            .s12cTSfw400,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    width: 79,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: const Color(
                                                          0xffDADADA,
                                                        ),
                                                        width: 1,
                                                      ),
                                                      color: const Color(
                                                        0xffF2F2F2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "${state.storeItemModel.stockStorageInputAllocation!.length - state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length} ${getTovarString(state.storeItemModel.stockStorageInputAllocation!.length - state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length)}",
                                                        style: AppTextStyles
                                                            .s12cPfw400,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    width: 79,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: const Color(
                                                          0xffDADADA,
                                                        ),
                                                        width: 1,
                                                      ),
                                                      color: const Color(
                                                        0xffF2F2F2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "${state.storeItemModel.stockStorageInputAllocation?.where((e) => e.status == "success").length} ${getTovarString(state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length)}",
                                                        style: AppTextStyles
                                                            .s12cTgreenfw400,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            // {state.storeItemModel.stockStorageInputAllocation?.where((e) => e.status == "success").length}
                                            // Row(
                                            //   mainAxisAlignment:
                                            //       MainAxisAlignment
                                            //           .spaceBetween,
                                            //   children: [
                                            //     Expanded(
                                            //       flex: 3,
                                            //       child: Text(
                                            //         widget.order
                                            //                 .supplier ??
                                            //             "Null",
                                            //         maxLines: 1,
                                            //         style: AppTextStyles
                                            //             .s12cPfw600,
                                            //       ),
                                            //     ),
                                            //     Expanded(
                                            //       flex: 1,
                                            //       child: Container(
                                            //         width: 79,
                                            //         decoration:
                                            //             BoxDecoration(
                                            //           border: Border.all(
                                            //               color: const Color(
                                            //                   0xffDADADA),
                                            //               width: 1),
                                            //           color: const Color(
                                            //               0xffF2F2F2),
                                            //           borderRadius:
                                            //               BorderRadius
                                            //                   .circular(
                                            //                       6),
                                            //         ),
                                            //         child: Center(
                                            //           child: Text(
                                            //             "${state.storeItemModel.stockStorageInputAllocation!.length - state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length} ${getTovarString(state.storeItemModel.stockStorageInputAllocation!.length - state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length)}",
                                            //             style:
                                            //                 const TextStyle(
                                            //               fontSize: 12,
                                            //               fontWeight:
                                            //                   FontWeight
                                            //                       .w400,
                                            //               color: AppColors
                                            //                   .primary,
                                            //             ),
                                            //           ),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),

                                            // widget.order.invoice != null
                                            //     ? Row(
                                            //         mainAxisAlignment:
                                            //             MainAxisAlignment
                                            //                 .spaceBetween,
                                            //         children: [
                                            //           Expanded(
                                            //             flex: 5,
                                            //             child: Text(
                                            //               "Дог : ${widget.order.parent}",
                                            //               maxLines: 1,
                                            //               style: AppTextStyles
                                            //                   .s12cTPfw500,
                                            //             ),
                                            //           ),
                                            //           Expanded(
                                            //             flex: 1,
                                            //             child: Text(
                                            //               DateTimeService
                                            //                   .formatDay(widget
                                            //                       .order
                                            //                       .parentContractDate),
                                            //               maxLines: 1,
                                            //               style: AppTextStyles
                                            //                   .s10HourStyleBlack,
                                            //             ),
                                            //           ),
                                            //           Expanded(
                                            //             flex: 2,
                                            //             child: Container(
                                            //               width: 79,
                                            //               decoration:
                                            //                   BoxDecoration(
                                            //                 border: Border.all(
                                            //                     color: const Color(
                                            //                         0xffDADADA),
                                            //                     width: 1),
                                            //                 color: const Color(
                                            //                     0xffF2F2F2),
                                            //                 borderRadius:
                                            //                     BorderRadius
                                            //                         .circular(
                                            //                             6),
                                            //               ),
                                            //               child: Center(
                                            //                 child: Text(
                                            //                   "  ${state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length} ${getTovarString(state.storeItemModel.stockStorageInputAllocation!.where((e) => e.status == "success").length)}",
                                            //                   style: AppTextStyles
                                            //                       .s12cTgreenfw400,
                                            //                 ),
                                            //               ),
                                            //             ),
                                            //           ),
                                            //         ],
                                            //       )
                                            //     : const SizedBox(),
                                            // Row(
                                            //   mainAxisAlignment:
                                            //       MainAxisAlignment
                                            //           .spaceBetween,
                                            //   children: [
                                            //     Expanded(
                                            //       flex: 5,
                                            //       child: Text(
                                            //         "Доп. Дог : ${widget.order.contract!}",
                                            //         maxLines: 1,
                                            //         style: AppTextStyles
                                            //             .s12cTPfw500,
                                            //       ),
                                            //     ),
                                            //     Expanded(
                                            //       flex: 1,
                                            //       child: Text(
                                            //         DateTimeService
                                            //             .formatDay(widget
                                            //                 .order
                                            //                 .contractDate),
                                            //         maxLines: 1,
                                            //         style: AppTextStyles
                                            //             .s10HourStyleBlack,
                                            //       ),
                                            //     ),
                                            //     Expanded(
                                            //       flex: 2,
                                            //       child: Container(
                                            //         width: 79,
                                            //         decoration:
                                            //             BoxDecoration(
                                            //           border: Border.all(
                                            //               color: Color
                                            //                   .fromARGB(
                                            //                       255,
                                            //                       6,
                                            //                       150,
                                            //                       11),
                                            //               width: 1),
                                            //           color: const Color
                                            //               .fromARGB(255,
                                            //               6, 150, 11),
                                            //           borderRadius:
                                            //               BorderRadius
                                            //                   .circular(
                                            //                       6),
                                            //         ),
                                            //         child: Center(
                                            //           child: Text(
                                            //             "Одобрено",
                                            //             style: AppTextStyles
                                            //                 .s12cWfw600,
                                            //           ),
                                            //         ),
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),

                                            // const Row(),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        flex: 9,
                                        child: ListView.separated(
                                          padding: const EdgeInsets.all(16),
                                          itemCount: state
                                              .storeItemModel
                                              .stockStorageInputAllocation!
                                              .length,
                                          clipBehavior: Clip.antiAlias,
                                          itemBuilder: (context, index) {
                                            final stockStorageInputAllocation =
                                                state
                                                    .storeItemModel
                                                    .stockStorageInputAllocation![index];
                                            return StoreItemWidget(
                                              stockStorageAllocation:
                                                  stockStorageInputAllocation,
                                              index: index,
                                              hasBarcode: hasBarcode,
                                              hasUnique: hasUnique,
                                              itemNumber: itemNumber,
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
                                if (state
                                        .storeItemModel
                                        .stockStorageInputAllocation
                                        ?.first
                                        .status ==
                                    "success")
                                  Column(
                                    children: [
                                      const Spacer(),
                                      CupertinoButton(
                                        onPressed: () {
                                          context
                                              .read<StoreAllocationBloc>()
                                              .add(
                                                CompleteStoreItemEvent(
                                                  itemId: widget.order.id
                                                      .toString(),
                                                ),
                                              );
                                        },
                                        child: Container(
                                          height: 44,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            gradient: const LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [
                                                Color(0xffff821a),
                                                Color(0xffff3300),
                                              ],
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
                              ],
                            )
                          : const Text("data"),
                    ),
                  )
                else if (state is BeforeCompleteStoreItemState)
                  Expanded(
                    child: Column(
                      children: [
                        const Spacer(),
                        const Image(
                          image: AssetImage("assets/icons/Successicon.png"),
                        ),
                        const Text(
                          "Заказ “H047 6724 7614” принят!",
                          style: TextStyle(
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
                            context.read<StoreAllocationBloc>().add(
                              CompleteStoreItemEvent(
                                itemId: widget.order.id.toString(),
                              ),
                            );
                            setState(() {
                              completeStorage = true;
                            });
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
                else if (state is StoreAllocationFailure)
                  Text(state.failure.message)
                else
                  const Text("State not found"),
              ],
            ),
          );
        },
        listener: (BuildContext context, StoreAllocationState state) {
          if (state is BeforeCompleteStoreItemState) {
            Future.delayed(const Duration(seconds: 7), () {
              if (!completeStorage) {
                // ignore: use_build_context_synchronously
                context.read<StoreAllocationBloc>().add(
                  CompleteStoreItemEvent(itemId: widget.order.id.toString()),
                );
              }
            });
          } else if (state is CompleteStoreItemState) {
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }
}
