import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:octo_image/octo_image.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/common_widgets/bsh_widgets.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_receiving_model.dart';

class RsItemWidget extends StatelessWidget {
  final ReceivingItem item;
  final String? storageName;
  final int index;
  final int checkIndex;
  final int itemNumber;
  final bool hasBarcode;
  final bool hasUnique;
  final Function(int, int) onTap;
  final Function(int, int) onDoubleTap;
  final Function(String) onYacheykaTap;

  const RsItemWidget({
    super.key,
    required this.item,
    required this.storageName,
    required this.index,
    required this.checkIndex,
    required this.hasBarcode,
    required this.hasUnique,
    required this.itemNumber,
    required this.onTap,
    required this.onDoubleTap,
    required this.onYacheykaTap,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: item.storageName != null ? 0.8 : 1,
      child: Container(
        height: 200.h,
        padding: EdgeInsets.all(10.w),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: SizedBox(
                height: 180.h,
                child: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) =>
                              ImageZoomDialog(image: item.product!.image),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: const Color(0xff697D95).withValues(alpha: 0.4),
                        ),
                        child: OctoImage(
                          height: 210.h,
                          image: item.product!.image != null
                              ? NetworkImage(item.product!.image!)
                              : const AssetImage("assets/image/Error.png"),
                          placeholderBuilder:
                              OctoPlaceholder.circularProgressIndicator(),
                          errorBuilder: OctoError.icon(color: Colors.red),
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    if (index == checkIndex && itemNumber != 0)
                      Container(
                        height: 180.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: const Color(0xff697D95).withValues(alpha: 0.4),
                        ),
                        child: Center(
                          child: Stack(
                            children: [
                              Text(
                                'x$itemNumber',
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
                                'x$itemNumber',
                                style: const TextStyle(
                                  fontSize: 55,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white, // Ichki matn rangi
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
              child: Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Ячейка:", style: AppTextStyles.s12cTPfw500),
                    Expanded(
                      flex: 1,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                item.storageName != null
                                    ? item.storageName!
                                    : index == checkIndex
                                    ? storageName ?? "Сканируй ячейку"
                                    : "Сканируй ячейку",
                                style: AppTextStyles.s38cTPfw500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onDoubleTap: () async {
                              if (index == checkIndex &&
                                  itemNumber == item.count) {
                                int barcode = await getBarcodeBSh(context);
                                onYacheykaTap(barcode.toString());
                              }
                            },
                            child: Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: item.storageName != null
                                    ? AppColors.textGreen
                                    : index == checkIndex &&
                                          itemNumber == item.count
                                    ? const Color(0xffFF831B)
                                    : AppColors.grey,
                              ),
                              child: const Center(
                                child: Image(
                                  image: AssetImage("assets/icons/barcode.png"),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Товар:", style: AppTextStyles.s10cTPfw500),
                          Expanded(
                            child: AutoSizeText(
                              item.product!.title ?? "null",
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
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "x${item.count}",
                              style: AppTextStyles.s30cTPfw500,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onLongPress: () {
                            if (true) {
                              onTap(item.count!, index);
                            }
                          },
                          onDoubleTap: () async {
                            if (item.storageName == null) {
                              int barcode = await getBarcodeBSh(context);

                              if (barcode.toString() ==
                                  item.product!.barcode.toString()) {
                                onDoubleTap(item.count!, index);
                                print("$barcode");
                              } else {
                                ToastUtil.showError(
                                  message: "Штрихкод не совпадает",
                                  context: context,
                                );
                              }
                            }
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color:
                                  (index == checkIndex &&
                                          itemNumber == item.count) ||
                                      item.storageName != null
                                  ? AppColors.textGreen
                                  : index == checkIndex && itemNumber != 0
                                  ? const Color(0xffFF831B)
                                  : AppColors.grey,
                            ),
                            child: const Center(
                              child: Image(
                                image: AssetImage("assets/icons/barcode.png"),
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
      ),
    );
  }
}
