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
import 'package:makalatura/features/common_widgets/w_shimmer_loading.dart';
import 'package:makalatura/features/picker_rs/order/presentation/manager/rs_item_bloc.dart';
import 'package:makalatura/features/picker_rs/order/presentation/widgets/rs_order_product_widget.dart';

class RsPickerItemPageForm extends StatefulWidget {
  const RsPickerItemPageForm({super.key});

  @override
  State<RsPickerItemPageForm> createState() => _RsPickerItemPageFormState();
}

class _RsPickerItemPageFormState extends State<RsPickerItemPageForm>
    with RouteAware {
  TextEditingController idController = TextEditingController();
  bool hasUnique = false;
  bool hasBarcode = false;
  bool completeStorage = false;
  int itemNumber = 0;
  Timer? _debounceTimer;
  int checkIndex = 0;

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
    context.read<RsPickerItemBloc>().add(ListRsPickerItemEvent());
    super.initState();
  }

  void onTap() {
    setState(() {
      hasUnique = true;
    });
  }

  void onDoubleTap() {}

  void onLongPress(int count, int index) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<RsPickerItemBloc, RsPickerItemState>(
        builder: (BuildContext context, RsPickerItemState state) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (state is AllRsPickerItemState)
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
                              spacing: 20.w,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Номер заказа : ${state.pickerItemModel.id}",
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
                                          "${DateTimeService.formatDayTime(state.pickerItemModel.createdAt)} ",
                                          style: AppTextStyles.s12cTPfw600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  spacing: 20.w,
                                  children: [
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
                                            "${state.pickerItemModel.rcCollectionItems?.length} ${getTovarString(state.pickerItemModel.rcCollectionItems!.length)}",
                                            style: AppTextStyles.s12cTSfw500,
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
                                            "${state.pickerItemModel.rcCollectionItems!.length - state.pickerItemModel.rcCollectionItems!.where((e) => e.status == "success").length} ${getTovarString(state.pickerItemModel.rcCollectionItems!.length - state.pickerItemModel.rcCollectionItems!.where((e) => e.status == "success").length)}",
                                            style: AppTextStyles.s12cPfw500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: GestureDetector(
                                        onLongPress: () {
                                          context.read<RsPickerItemBloc>().add(
                                            CompleteRs(
                                              orderProducts:
                                                  state.pickerItemModel,
                                            ),
                                          );
                                        },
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
                                              "${state.pickerItemModel.rcCollectionItems!.where((e) => e.status == "success").length} ${getTovarString(state.pickerItemModel.rcCollectionItems!.where((e) => e.status == "success").length)}",
                                              style:
                                                  AppTextStyles.s12cTgreenfw400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            color: AppColors.primary,
                            onRefresh: () async {
                              context.read<RsPickerItemBloc>().add(
                                ListRsPickerItemEvent(),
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
                                        const Duration(milliseconds: 150),
                                        () async {
                                          idController.clear();
                                          if (value[0] == '2') {
                                            value = value.substring(0, 7);
                                          }
                                          if (hasUnique) {
                                            LoggerService.d(
                                              state
                                                  .pickerItemModel
                                                  .rcCollectionItems!
                                                  .first
                                                  .product!
                                                  .barcode!,
                                            );
                                            LoggerService.d(value.trim());
                                            if (value.trim() ==
                                                state
                                                    .pickerItemModel
                                                    .rcCollectionItems!
                                                    .first
                                                    .product!
                                                    .barcode!) {
                                              setState(() {
                                                itemNumber++;
                                              });
                                              if (itemNumber ==
                                                  state
                                                      .pickerItemModel
                                                      .rcCollectionItems!
                                                      .first
                                                      .count) {
                                                context
                                                    .read<RsPickerItemBloc>()
                                                    .add(
                                                      CheckRsPickerItemEvent(
                                                        productId: state
                                                            .pickerItemModel
                                                            .rcCollectionItems!
                                                            .first
                                                            .product!
                                                            .id!
                                                            .toString(),
                                                        allocationId: state
                                                            .pickerItemModel
                                                            .rcCollectionItems!
                                                            .first
                                                            .id!
                                                            .toString(),
                                                        verifiedCount:
                                                            itemNumber,
                                                        lotNumber: state
                                                            .pickerItemModel
                                                            .rcCollectionItems!
                                                            .first
                                                            .lotNumber!
                                                            .toString(),
                                                      ),
                                                    );
                                              }
                                            } else {
                                              showToast("Barcode error");
                                            }
                                          } else {
                                            print(value);
                                            if (value.trim() ==
                                                state
                                                    .pickerItemModel
                                                    .rcCollectionItems!
                                                    .first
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
                                    ),
                                    controller: idController,
                                  ),
                                ),
                                Column(
                                  children: [
                                    // OrderTopWidget(
                                    //   orders: widget.orders,
                                    //   products: state.products,
                                    // ),
                                    Expanded(
                                      flex: 9,
                                      child: ListView.separated(
                                        padding: const EdgeInsets.all(16),
                                        itemCount: state
                                            .pickerItemModel
                                            .rcCollectionItems!
                                            .length,
                                        clipBehavior: Clip.antiAlias,
                                        itemBuilder: (context, index) {
                                          final rcCollectionItem = state
                                              .pickerItemModel
                                              .rcCollectionItems![index];
                                          return RsPickerItemWidget(
                                            rcCollectionItem: rcCollectionItem,
                                            index: index,
                                            hasBarcode: hasBarcode,
                                            hasUnique: hasUnique,
                                            itemNumber: itemNumber,
                                            onTap: onTap,
                                            onDoubleTap: () {
                                              context
                                                  .read<RsPickerItemBloc>()
                                                  .add(
                                                    CheckRsPickerItemEvent(
                                                      productId: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .product!
                                                          .id!
                                                          .toString(),
                                                      allocationId: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .id!
                                                          .toString(),
                                                      verifiedCount: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .count!,
                                                      lotNumber: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .lotNumber!
                                                          .toString(),
                                                    ),
                                                  );
                                            },
                                            onLongPress: () {
                                              context
                                                  .read<RsPickerItemBloc>()
                                                  .add(
                                                    CheckRsPickerItemEvent(
                                                      productId: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .product!
                                                          .id!
                                                          .toString(),
                                                      allocationId: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .id!
                                                          .toString(),
                                                      verifiedCount: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .count!,
                                                      lotNumber: state
                                                          .pickerItemModel
                                                          .rcCollectionItems!
                                                          .first
                                                          .lotNumber!
                                                          .toString(),
                                                    ),
                                                  );
                                            },
                                            checkIndex: checkIndex,
                                          );
                                        },
                                        separatorBuilder:
                                            (BuildContext context, int index) {
                                              return const SizedBox(height: 16);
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
                else if (state is RsPickerItemLoadingState)
                  Expanded(
                    child: WShimmerLoading(
                      itemCount: 3,
                      itemSpacing: 16,
                      itemHeight: 250.h,
                    ),
                  )
                else if (state is CompletedRs)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Container(
                            height: 100,
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.white,
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Ищем свободного курьера для ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  "ДОСТАВКИ!",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff13B541),
                                  ),
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    Text(
                                      "Сбор продуктов закончено за:  ",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      "03:15",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffFF3300),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          CupertinoButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Container(
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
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
                                  "Выйти на главное",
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
                    ),
                  )
                else if (state is RsPickerItemFailure)
                  Expanded(
                    child: RefreshIndicator(
                      color: const Color(0xffff831b),
                      onRefresh: () async {
                        context.read<RsPickerItemBloc>().add(
                          ListRsPickerItemEvent(),
                        );
                      },
                      child: Center(
                        child: ListView(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                            Center(
                              child: Text(state.failure.message.toString()),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  const Text("State not found"),
              ],
            ),
          );
        },
        listener: (context, state) {
          if (state is CompletedRs) {
          } else if (state is AllRsPickerItemState) {
            setState(() {
              hasBarcode = false;
              hasUnique = false;
              itemNumber = 0;
            });
          }
        },
      ),
    );
  }
}
