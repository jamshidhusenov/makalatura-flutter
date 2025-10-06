import 'dart:io';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/date_picker.dart';
import 'package:flutter_holo_date_picker/i18n/date_picker_i18n.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/camera_common/camera_comment_page.dart';
import 'package:makalatura/features/common_widgets/bsh_widgets.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/dates_bottomsheet_widget.dart';

class ReceivingItemWidget extends StatefulWidget {
  final bool isReturning;
  final BuildContext newContext;
  final ReceivingItem receivingItem;
  final bool isReturn;
  final int index;
  final int checkIndex;
  final int itemNumber;
  final bool hasBarcode;
  final File? imageProduct;
  final DateTime? expireDate;
  final Function(DateTime) onExpireDate;
  final Function(File) onImagePicked;
  final Function(int, int) onItemNumber;
  final bool? isApproved;

  const ReceivingItemWidget({
    super.key,
    required this.isReturning,
    required this.newContext,
    required this.isReturn,
    required this.index,
    required this.checkIndex,
    required this.itemNumber,
    required this.hasBarcode,
    required this.receivingItem,
    required this.imageProduct,
    required this.expireDate,
    required this.onExpireDate,
    required this.onImagePicked,
    required this.onItemNumber,
    required this.isApproved,
  });

  @override
  State<ReceivingItemWidget> createState() => _ReceivingItemWidgetState();
}

class _ReceivingItemWidgetState extends State<ReceivingItemWidget> {
  bool hasPhoto = false;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);
      widget.onImagePicked(imageFile);
      setState(() {});
    }
  }

  Future<void> expireDate() async {
    DateTime? newInvoiceDate;
    DateTime? newExpireDate = await DatePicker.showSimpleDatePicker(
      context,
      titleText: "Выберите дату",
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        Duration(days: widget.receivingItem.product?.expireDays ?? 0),
      ),
      backgroundColor: const Color(0xffff821a),
      textColor: Colors.white,
      dateFormat: "dd-MMMM-yyyy",
      locale: DateTimePickerLocale.ru,
      looping: true,
      confirmText: "Oк",
      cancelText: "Oтменить",
    );

    newInvoiceDate = newExpireDate;
    widget.onItemNumber(0, widget.index);

    // ignore: use_build_context_synchronously
    if (newInvoiceDate!.isAfter(DateTime.now())) {
      print(newInvoiceDate.toIso8601String());
      widget.newContext.read<ReceivingPurchaseBloc>().add(
        VerifyReceivingItemEvent(
          receivingItem: widget.receivingItem,
          expireDate: newInvoiceDate,
          verifyCount: widget.itemNumber,
        ),
      );
    }
  }

  Future<void> newExpireDate() async {
    DateTime? newInvoiceDate;
    DateTime? newExpireDate = await DatePicker.showSimpleDatePicker(
      context,
      titleText: "Выберите дату",
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
      backgroundColor: const Color(0xffff821a),
      textColor: Colors.white,
      dateFormat: "dd-MMMM-yyyy",
      locale: DateTimePickerLocale.ru,
      looping: true,
      confirmText: "Oк",
      cancelText: "Oтменить",
    );

    print(newExpireDate);

    newInvoiceDate = newExpireDate;

    // ignore: use_build_context_synchronously

    if (newInvoiceDate!.isAfter(DateTime.now())) {
      widget.newContext.read<ReceivingPurchaseBloc>().add(
        VerifyReceivingItemEvent(
          receivingItem: widget.receivingItem,
          expireDate: newInvoiceDate,
          verifyCount: widget.itemNumber,
        ),
      );
    }
  }

  String formatNumber(num number) {
    // Raqamni ikkiga ajratish (butun va o'nlik qismi)
    List<String> parts = number.toStringAsFixed(1).split('.');

    // Butun qismini vergullar bilan formatlash
    String formattedWhole = parts[0].replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match match) => '${match.group(1)} ',
    );

    // Formatlangan raqamni qaytarish
    return '$formattedWhole.${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xffA6B6C8).withValues(alpha: 0.24),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff7090B0).withValues(alpha: 0.08),
            offset: const Offset(0, 8),
            blurRadius: 16,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Expanded(
                      flex: 7,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => ImageZoomDialog(
                                    image: widget.receivingItem.product?.image,
                                  ),
                                );
                              },
                              child: widget.receivingItem.product?.image != null
                                  ? CachedNetworkImage(
                                      imageUrl:
                                          widget.receivingItem.product!.image!,
                                      placeholder: (context, url) =>
                                          const CircularProgressIndicator(),
                                      errorWidget: (context, url, error) =>
                                          Image.asset('assets/image/Error.png'),
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      'assets/image/Error.png',
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            if ((widget.index == widget.checkIndex) &&
                                widget.itemNumber != 0)
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: const Color(
                                    0xff697D95,
                                  ).withValues(alpha: 0.4),
                                ),
                                child: Center(
                                  child: Stack(
                                    children: [
                                      Text(
                                        'x${widget.itemNumber}',
                                        style: TextStyle(
                                          fontSize: 55,
                                          fontWeight: FontWeight.bold,
                                          foreground: Paint()
                                            ..style = PaintingStyle.stroke
                                            ..strokeWidth = 7
                                            ..color = Colors.black,
                                        ),
                                      ),
                                      Text(
                                        'x${widget.itemNumber}',
                                        style: const TextStyle(
                                          fontSize: 55,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Colors.white, // Ichki matn rangi
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            if ((widget.index != widget.checkIndex) &&
                                widget.receivingItem.verifiedCount != 0 &&
                                widget.receivingItem.verifiedCount !=
                                    widget.receivingItem.count)
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: const Color(
                                    0xff697D95,
                                  ).withValues(alpha: 0.4),
                                ),
                                child: Center(
                                  child: Stack(
                                    children: [
                                      Text(
                                        'x${widget.receivingItem.verifiedCount}',
                                        style: TextStyle(
                                          fontSize: 55,
                                          fontWeight: FontWeight.bold,
                                          foreground: Paint()
                                            ..style = PaintingStyle.stroke
                                            ..strokeWidth = 7
                                            ..color = Colors.black,
                                        ),
                                      ),
                                      Text(
                                        'x${widget.receivingItem.verifiedCount}',
                                        style: const TextStyle(
                                          fontSize: 55,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Colors.white, // Ichki matn rangi
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 0,
                          bottom: 20,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AnimationButtonEffect(
                              onTap: () {
                                if ((widget.index == widget.checkIndex &&
                                    widget.itemNumber ==
                                        widget.receivingItem.count)) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const CameraScreen(),
                                    ),
                                  );

                                  setState(() {
                                    hasPhoto = true;
                                  });
                                }
                              },
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color:
                                      (widget.receivingItem.verifiedCount != 0)
                                      ? AppColors.textGreen
                                      : Colors.grey,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    "assets/icons/camera_add.svg",
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AnimationButtonEffect(
                                onTap:
                                    (widget.index == widget.checkIndex &&
                                        widget.itemNumber ==
                                            widget.receivingItem.count)
                                    ? expireDate
                                    : (widget.receivingItem.expireDate != null)
                                    ? newExpireDate
                                    : null,
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: Colors.white,
                                    border: Border.all(
                                      width: 1,
                                      color: AppColors.grey,
                                    ),
                                  ),
                                  child: Center(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        maxLines: 1,
                                        widget.receivingItem.expireDate != null
                                            ? DateFormat('dd-MM-yyyy').format(
                                                widget.receivingItem.expireDate!
                                                    .toLocal(),
                                              )
                                            : (widget.expireDate != null &&
                                                  widget.index == 0)
                                            ? DateFormat('dd-MM-yyyy').format(
                                                widget.expireDate!.toLocal(),
                                              )
                                            : " Срок окончания ",
                                        style: AppTextStyles.s12cTPfw600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: SizedBox(
                    height: 230.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Наим. товара :",
                                style: AppTextStyles.s12cPfw500,
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.receivingItem.product?.title ?? "null",
                                  maxLines: 6,
                                  minFontSize: 10,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.s12cTPfw600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Наим. тов. в с/ф :",
                                style: AppTextStyles.s12cPfw500,
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.receivingItem.productInvoiceName ?? "",
                                  maxLines: 6,
                                  minFontSize: 10,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.s12cTPfw600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: AutoSizeText(
                                "Срок годности дней:",
                                style: AppTextStyles.s12cPfw500,
                                maxLines: 1,
                                minFontSize: 5,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              child: AutoSizeText(
                                widget.receivingItem.product?.expireDays
                                        .toString() ??
                                    "",
                                style: AppTextStyles.s12cTPfw600,
                                maxLines: 1,
                                minFontSize: 5,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Цена покупки с НДС :",
                                style: AppTextStyles.s12cPfw500,
                              ),
                              Row(
                                children: [
                                  const Spacer(),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      "${formatNumber(widget.receivingItem.product?.price ?? 0)} сум",
                                      style: AppTextStyles.s16cTPfw600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Row(
                            children: [
                              const Spacer(),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  "X${widget.receivingItem.count}",
                                  style: AppTextStyles.s30cTPfw500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              GestureDetector(
                                onTap: () async {
                                  if (widget.isApproved == true ||
                                      widget.isApproved == null) {
                                    if (widget.index == widget.checkIndex &&
                                        widget.itemNumber != 0) {
                                      widget.onItemNumber(0, widget.index);
                                      showDatesBSh(
                                        context,
                                        widget.receivingItem,
                                      );
                                    }
                                  } else {
                                    ToastUtil.showWarning(
                                      message:
                                          "Закуп ещё не одобрен. Обратитесь к бухгалтеру",
                                      context: context,
                                    );
                                  }
                                },
                                onLongPress: () async {
                                  if (widget.isReturn) {
                                    context.read<ReceivingPurchaseBloc>().add(
                                      VerifyReceivingItemEvent(
                                        receivingItem: widget.receivingItem,
                                        expireDate:
                                            widget.receivingItem.expireDate!,
                                        verifyCount:
                                            widget.receivingItem.count!,
                                      ),
                                    );
                                  } else if (widget.isApproved == true ||
                                      widget.isApproved == null) {
                                    if (widget.index == widget.checkIndex &&
                                        widget.itemNumber != 0) {
                                      if (widget.isReturning) {
                                        context
                                            .read<ReceivingPurchaseBloc>()
                                            .add(
                                              VerifyReceivingItemEvent(
                                                receivingItem:
                                                    widget.receivingItem,
                                                expireDate: widget
                                                    .receivingItem
                                                    .expireDate!,
                                                verifyCount: widget.itemNumber,
                                              ),
                                            );
                                      } else {
                                        widget.onItemNumber(
                                          widget.receivingItem.count!,
                                          widget.index,
                                        );
                                      }
                                    }
                                  } else {
                                    ToastUtil.showWarning(
                                      message:
                                          "Закуп ещё не одобрен. Обратитесь к бухгалтеру",
                                      context: context,
                                    );
                                  }
                                },
                                onDoubleTap: () async {
                                  if (widget.isApproved == true ||
                                      widget.isApproved == null) {
                                    int barcode = await getBarcodeBSh(context);
                                    String productBarcode =
                                        widget.receivingItem.product?.barcode ??
                                        "";

                                    if (barcode.toString() == productBarcode) {
                                      widget.onItemNumber(
                                        widget.receivingItem.count!,
                                        widget.index,
                                      );
                                    } else {
                                      ToastUtil.showError(
                                        message: "Штрихкод не совпадает",
                                        context: context,
                                      );
                                    }
                                  } else {
                                    ToastUtil.showWarning(
                                      message:
                                          "Закуп ещё не одобрен. Обратитесь к бухгалтеру",
                                      context: context,
                                    );
                                  }
                                },
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color:
                                        ((widget.receivingItem.verifiedCount !=
                                            0))
                                        ? const Color(0xff08D010)
                                        : widget.index == widget.checkIndex &&
                                              widget.itemNumber != 0
                                        ? const Color(0xffFF831B)
                                        : Colors.grey,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      (((widget.receivingItem.verifiedCount ==
                                              widget.receivingItem.count))
                                          ? "assets/icons/scannersv.svg"
                                          : "assets/icons/scannersv.svg"),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            width: 40,
            height: 20,
            decoration: const BoxDecoration(
              color: AppColors.grey,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: Center(
              child: Text(
                "${widget.index + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
