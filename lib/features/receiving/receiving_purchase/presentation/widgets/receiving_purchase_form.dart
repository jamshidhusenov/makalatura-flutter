import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/extensions/widget_extensions.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/dialog_util.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/bottom_sheet_widget.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/receiving_item_widget.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/text_field_widget.dart';

class ReceivingPurchasesForm extends StatefulWidget {
  final ReceivingModel order;

  const ReceivingPurchasesForm({super.key, required this.order});

  @override
  State<ReceivingPurchasesForm> createState() => _ReceivingPurchasesFormState();
}

class _ReceivingPurchasesFormState extends State<ReceivingPurchasesForm>
    with RouteAware {
  TextEditingController invoiceNumberController = TextEditingController();
  TextEditingController invoiceController = TextEditingController();
  TextEditingController invoiceDateController = TextEditingController();
  TextEditingController numberAvtoController = TextEditingController();
  TextEditingController nameDriverController = TextEditingController();
  TextEditingController idController = TextEditingController();
  TextEditingController commentController = TextEditingController();

  bool hasBarcode = false;
  bool completeStorage = false;

  int itemNumber = 0;
  int checkIndex = 2110;

  Timer? _debounceTimer;
  final FocusNode _focusNode = FocusNode();
  File? productImge;

  DateTime? datePicked;
  DateTime? expireDate;
  String? invoiceNumber;
  String datestr = "введите дату";
  bool showInvoiceBSh = true;

  String? selectedItem;

  final ScrollController _scrollController = ScrollController();

  void scrollToIndex(int index) {
    if (index < 0) return;

    final double itemHeight = 230.h; // Approximate height of each item
    const double separatorHeight = 16.0; // Height of separator

    final double targetPosition = index * (itemHeight + separatorHeight);

    _scrollController.animateTo(
      targetPosition,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    context.read<ReceivingPurchaseBloc>().add(ListPurchasesEvent());

    super.initState();
  }

  void _handleImagePicked(File image) {
    setState(() {
      productImge = image;
    });
  }

  void _handleExpireDate(DateTime date) {
    setState(() {
      expireDate = date;
    });
  }

  void _handleItemNumber(int number, int ncheckIndex) {
    setState(() {
      itemNumber = number;
      checkIndex = ncheckIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      // ignore: deprecated_member_use
      onPopInvoked: (didPop) async {
        if (didPop) return;

        DialogUtil.showYesNoDialog(
          context: context,
          message: "Вы хотите приостановить процесс?",
          onYes: () {
            Navigator.of(context).pop();
            ToastUtil.showWarning(
              message: "Процесс приостановлен",
              context: context,
            );
          },
        );
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        resizeToAvoidBottomInset: false,
        body: BlocConsumer<ReceivingPurchaseBloc, ReceivingPurchaseState>(
          builder: (BuildContext context, ReceivingPurchaseState state) {
            return Padding(
              padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (state is AllReceivingPurchasesState)
                    Expanded(
                      child: Column(
                        children: [
                          const SizedBox(height: 16),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          "Номер заказа : ${state.receivingItems.purchase}",
                                          maxLines: 1,
                                          style: AppTextStyles.s12cPfw600,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          DateTimeService.formatDayTime(
                                            state.receivingItems.supplyDueDate,
                                          ),
                                          style: AppTextStyles.s12cTPfw500,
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
                                              "${state.receivingItems.receivingItems!.length} ${getTovarString(state.receivingItems.receivingItems!.length)}",
                                              style: AppTextStyles.s12cTSfw400,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // {state.storeItemModel.stockStorageAllocation?.where((e) => e.status == "success").length}
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          state.receivingItems.supplier ??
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
                                              "${state.receivingItems.receivingItems!.length - state.receivingItems.receivingItems!.where((e) => e.count == e.verifiedCount).length} ${getTovarString(state.receivingItems.receivingItems!.length - state.receivingItems.receivingItems!.where((e) => e.count == e.verifiedCount).length)}",
                                              style: AppTextStyles.s12cPfw500,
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
                                        flex: 5,
                                        child: Text(
                                          "Дог : ${widget.order.parent}",
                                          maxLines: 1,
                                          style: AppTextStyles.s12cTPfw500,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          DateTimeService.formatDay(
                                            widget.order.parentContractDate,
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
                                              "${state.receivingItems.receivingItems!.where((e) => e.count == e.verifiedCount).length} ${getTovarString(state.receivingItems.receivingItems!.where((e) => e.count == e.verifiedCount).length)}",
                                              style:
                                                  AppTextStyles.s12cTgreenfw400,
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
                                      const Expanded(
                                        flex: 6,
                                        child: SizedBox(),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          width: 79,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color:
                                                  state
                                                          .receivingItems
                                                          .isApproved ==
                                                      true
                                                  ? const Color.fromARGB(
                                                      255,
                                                      6,
                                                      150,
                                                      11,
                                                    )
                                                  : const Color(0xffDADADA),
                                              width: 1,
                                            ),
                                            color:
                                                state
                                                        .receivingItems
                                                        .isApproved ==
                                                    true
                                                ? const Color.fromARGB(
                                                    255,
                                                    6,
                                                    150,
                                                    11,
                                                  )
                                                : const Color(0xffF2F2F2),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              state.receivingItems.isApproved ==
                                                      true
                                                  ? "Одобрено"
                                                  : "Ожидание",
                                              style:
                                                  state
                                                          .receivingItems
                                                          .isApproved ==
                                                      true
                                                  ? AppTextStyles.s12cWfw600
                                                  : AppTextStyles.s12cTPfw500,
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
                            flex: 1,
                            child: SizedBox(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 5,
                                      child: TextFieldWidget(
                                        controller: commentController,
                                        hintText: 'Комментария',
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    AnimationButtonEffect(
                                      onTap: () {},
                                      child: Container(
                                        height: 44,
                                        width: 44,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: AppColors.primary,
                                            width: 2,
                                          ),
                                        ),
                                        child: const Image(
                                          image: AssetImage(
                                            "assets/icons/error_bell.png",
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    AnimationButtonEffect(
                                      onTap: () {
                                        DialogUtil.showYesNoDialog(
                                          context: context,
                                          message:
                                              "Вы хотите приостановить процесс?",
                                          onYes: () {
                                            Navigator.of(context).pop();
                                            ToastUtil.showWarning(
                                              message: "Процесс приостановлен",
                                              context: context,
                                            );
                                          },
                                        );
                                      },
                                      child: Container(
                                        height: 44,
                                        width: 44,
                                        decoration: BoxDecoration(
                                          color: AppColors.orangeButton,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: const Image(
                                          image: AssetImage(
                                            "assets/icons/pause_icon.png",
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    AnimationButtonEffect(
                                      onTap: () {
                                        DialogUtil.showYesNoDialog(
                                          context: context,
                                          message:
                                              "Вы хотите остановить процесс?",
                                          onYes: () {
                                            context
                                                .read<ReceivingPurchaseBloc>()
                                                .add(CancelPurchasesEvent());
                                            ToastUtil.showError(
                                              message: "Процесс остановлен",
                                              context: context,
                                            );
                                          },
                                        );
                                      },
                                      child: Container(
                                        height: 44,
                                        width: 44,
                                        decoration: BoxDecoration(
                                          color: AppColors.redButton,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: const Image(
                                          image: AssetImage(
                                            "assets/icons/cancel_icon.png",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 8,
                            child: RefreshIndicator(
                              color: const Color(0xffff831b),
                              onRefresh: () async {
                                context.read<ReceivingPurchaseBloc>().add(
                                  ListPurchasesEvent(),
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
                                        if (state.receivingItems.isApproved ==
                                                true ||
                                            state.receivingItems.isApproved ==
                                                null) {
                                          _debounceTimer?.cancel();

                                          _debounceTimer = Timer(const Duration(milliseconds: 200), () async {
                                            idController.clear();

                                            if (value.startsWith('26') &&
                                                value.length > 10) {
                                              value = value.substring(0, 7);
                                            }

                                            LoggerService.i(value);

                                            LoggerService.i(
                                              itemNumber.toString(),
                                            );

                                            bool shouldShowDialog = true;

                                            if (state.receivingItems.invoice ==
                                                    null &&
                                                !state
                                                    .receivingItems
                                                    .isReturn!) {
                                              showBSh(
                                                context,
                                                invoiceController,
                                                numberAvtoController,
                                                nameDriverController,
                                              ).whenComplete(() {
                                                _focusNode.requestFocus();
                                              });
                                            } else {
                                              for (
                                                int i = 0;
                                                i <
                                                    state
                                                        .receivingItems
                                                        .receivingItems!
                                                        .length;
                                                i++
                                              ) {
                                                if (value.trim() ==
                                                    state
                                                        .receivingItems
                                                        .receivingItems![i]
                                                        .product
                                                        ?.barcode
                                                        .toString()) {
                                                  LoggerService.d(i.toString());
                                                  shouldShowDialog = false;
                                                  if (state
                                                          .receivingItems
                                                          .receivingItems![i]
                                                          .count ==
                                                      state
                                                          .receivingItems
                                                          .receivingItems![i]
                                                          .verifiedCount) {
                                                    ToastUtil.showInfo(
                                                      message:
                                                          "Qabul qilingan tovar",
                                                      context: context,
                                                    );
                                                  } else {
                                                    if (itemNumber > 0 &&
                                                        checkIndex == i) {
                                                      if (itemNumber ==
                                                              state
                                                                  .receivingItems
                                                                  .receivingItems![i]
                                                                  .count &&
                                                          !state
                                                              .receivingItems
                                                              .isReturn!) {
                                                        ToastUtil.showError(
                                                          message:
                                                              "Sanani kiriting",
                                                          context: context,
                                                        );
                                                      } else {
                                                        setState(() {
                                                          itemNumber++;
                                                          checkIndex = i;
                                                        });
                                                        if (state
                                                                    .receivingItems
                                                                    .receivingItems![checkIndex]
                                                                    .count! ==
                                                                itemNumber &&
                                                            state
                                                                .receivingItems
                                                                .isReturn!) {
                                                          context
                                                              .read<
                                                                ReceivingPurchaseBloc
                                                              >()
                                                              .add(
                                                                VerifyReceivingItemEvent(
                                                                  receivingItem: state
                                                                      .receivingItems
                                                                      .receivingItems![checkIndex],
                                                                  expireDate: state
                                                                      .receivingItems
                                                                      .receivingItems![checkIndex]
                                                                      .expireDate!,
                                                                  verifyCount: state
                                                                      .receivingItems
                                                                      .receivingItems![checkIndex]
                                                                      .count!,
                                                                ),
                                                              );
                                                        } else {
                                                          break;
                                                        }
                                                      }
                                                    } else {
                                                      scrollToIndex(i);

                                                      setState(() {
                                                        itemNumber = 1;
                                                        checkIndex = i;
                                                      });

                                                      if (state
                                                                  .receivingItems
                                                                  .receivingItems![checkIndex]
                                                                  .count! ==
                                                              1 &&
                                                          state
                                                              .receivingItems
                                                              .isReturn!) {
                                                        context.read<ReceivingPurchaseBloc>().add(
                                                          VerifyReceivingItemEvent(
                                                            receivingItem: state
                                                                .receivingItems
                                                                .receivingItems![checkIndex],
                                                            expireDate: state
                                                                .receivingItems
                                                                .receivingItems![checkIndex]
                                                                .expireDate!,
                                                            verifyCount: state
                                                                .receivingItems
                                                                .receivingItems![checkIndex]
                                                                .count!,
                                                          ),
                                                        );
                                                      } else {
                                                        break;
                                                      }
                                                    }
                                                  }
                                                } else {}
                                              }

                                              if (shouldShowDialog) {
                                                ToastUtil.showWarning(
                                                  message: "Tovar topilmadi",
                                                  context: context,
                                                );
                                              }

                                              _focusNode.requestFocus();
                                            }
                                          });
                                        } else {
                                          idController.clear();
                                          _focusNode.requestFocus();
                                          ToastUtil.showWarning(
                                            message:
                                                "Закуп ещё не одобрен. Обратитесь к бухгалтеру",
                                            context: context,
                                          );
                                        }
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
                                          .receivingItems
                                          .receivingItems!
                                          .isNotEmpty)
                                        Expanded(
                                          child: ListView.separated(
                                            controller: _scrollController,
                                            padding: const EdgeInsets.only(
                                              right: 16,
                                              left: 16,
                                              top: 0,
                                              bottom: 70,
                                            ),
                                            itemCount: state
                                                .receivingItems
                                                .receivingItems!
                                                .length,
                                            itemBuilder: (context, index) {
                                              final order = state
                                                  .receivingItems
                                                  .receivingItems![index];
                                              return ReceivingItemWidget(
                                                isReturn:
                                                    state
                                                        .receivingItems
                                                        .isReturn ??
                                                    true,
                                                isReturning:
                                                    state
                                                        .receivingItems
                                                        .invoice ==
                                                    null,
                                                newContext: context,
                                                index: index,
                                                checkIndex: checkIndex,
                                                itemNumber: itemNumber,
                                                hasBarcode: hasBarcode,
                                                receivingItem: order,
                                                imageProduct: productImge,
                                                expireDate: expireDate,
                                                onExpireDate: _handleExpireDate,
                                                onImagePicked:
                                                    _handleImagePicked,
                                                onItemNumber: _handleItemNumber,
                                                isApproved: state
                                                    .receivingItems
                                                    .isApproved,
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
                                  if (state.receivingItems.purchase == null)
                                    Column(
                                      children: [
                                        const Spacer(),
                                        CupertinoButton(
                                          onPressed: () {
                                            DialogUtil.showYesNoDialog(
                                              context: context,
                                              message:
                                                  "Вы действительно хотите завершить?",
                                              onYes: () {
                                                context
                                                    .read<
                                                      ReceivingPurchaseBloc
                                                    >()
                                                    .add(
                                                      CompletePurchasesEvent(
                                                        comment:
                                                            commentController
                                                                .text
                                                                .trim(),
                                                        isReturn: true,
                                                      ),
                                                    );
                                              },
                                            );
                                          },
                                          child: Container(
                                            height: 44,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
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
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (state is ReceivingPurchasesLoadingState)
                    SizedBox(
                      height: MediaQuery.of(context).size.height - 162 - 110,
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  else if (state is ReceivingPurchasesInitial)
                    SizedBox(
                      height: MediaQuery.of(context).size.height - 162 - 110,
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  else if (state is ReceivingPurchaseFailure)
                    Expanded(
                      child: Center(
                        child: Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Text(
                                      state.failure.message.toString(),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ).withPadding(const EdgeInsets.all(16)),
                              ),
                            ),
                            AnimationButtonEffect(
                              onTap: () {
                                context.read<ReceivingPurchaseBloc>().add(
                                  ListPurchasesEvent(),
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
                            ).withPadding(
                              const EdgeInsets.symmetric(horizontal: 16),
                            ),
                            AnimationButtonEffect(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              child: Container(
                                height: 44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  gradient: AppColors.buttonGradient,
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
                            ).withPadding(
                              const EdgeInsets.only(
                                top: 16,
                                left: 16,
                                right: 16,
                                bottom: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (state is CompletedReceivingPurchase)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            const Spacer(),
                            const Image(
                              image: AssetImage("assets/icons/Successicon.png"),
                            ),
                            Text(
                              "Заказ “${widget.order.purchase}” принят!",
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
                  else
                    const Text("State not found"),
                ],
              ),
            );
          },
          listener: (context, state) {
            if (state is CompletedReceivingPurchase) {
              // Timer(const Duration(seconds: 3), () {
              //   Navigator.of(context).pop();
              // });
            } else if (state is AllReceivingPurchasesState) {
              if (state.receivingItems.invoice == null &&
                  !state.receivingItems.isReturn!) {
                Future.delayed(const Duration(seconds: 1)).then((_) {
                  // ignore: use_build_context_synchronously
                  showBSh(
                    context,
                    invoiceController,
                    numberAvtoController,
                    nameDriverController,
                  );
                });
              }
            } else if (state is CancelReceivingPurchasesState) {
              Navigator.of(context).pop();
            }
          },
        ),
      ),
    );
  }
}
