import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:octo_image/octo_image.dart';
import 'package:makalatura/core/extensions/widget_extensions.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/common_widgets/bsh_widgets.dart';
import 'package:makalatura/features/picker_rs/order/data/remote/models/rs_picker_item_model.dart';

class RsPickerItemWidget extends StatelessWidget {
  final RcCollectionItem rcCollectionItem;
  final int index;
  final int checkIndex;

  final int itemNumber;
  final bool hasBarcode;
  final bool hasUnique;

  final Function() onTap;

  final Function() onDoubleTap;
  final Function() onLongPress;

  const RsPickerItemWidget({
    super.key,
    required this.rcCollectionItem,
    required this.index,
    required this.checkIndex,
    required this.hasBarcode,
    required this.hasUnique,
    required this.itemNumber,
    required this.onTap,
    required this.onDoubleTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: rcCollectionItem.status == "success" ? 0.8 : 1,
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
              flex: 1,
              child: SizedBox(
                height: 180.h,
                child: Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => ImageZoomDialog(
                            image: rcCollectionItem.product!.image,
                          ),
                        );
                      },
                      child: Container(
                        height: 180.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: const Color.fromARGB(
                            255,
                            231,
                            200,
                            164,
                          ).withValues(alpha: 0.2),
                        ),
                        child: OctoImage(
                          height: 230.h,
                          image: rcCollectionItem.product!.image != null
                              ? NetworkImage(rcCollectionItem.product!.image!)
                              : const AssetImage("assets/image/Error.png"),
                          placeholderBuilder:
                              OctoPlaceholder.circularProgressIndicator(),
                          errorBuilder: OctoError.icon(color: Colors.red),
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    if (!(index == 0 && itemNumber == 0) && index == 0)
                      Container(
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
              flex: 1,
              child: Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Ячейка:", style: AppTextStyles.s12cTPfw600),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              rcCollectionItem.storage ?? "не найдено",
                              style: AppTextStyles.s38cTPfw500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onDoubleTap: () async {
                            if (rcCollectionItem.uniqueCode != null) {
                              int barcode = await getBarcodeBSh(context);

                              if (barcode.toString() ==
                                  rcCollectionItem.uniqueCode.toString()) {
                                onTap();
                                print("$barcode");
                              } else {
                                ToastUtil.showError(
                                  message: "Штрихкод не совпадает",
                                  context: context,
                                );
                              }
                            }
                          },
                          onLongPress: () => onTap(),
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color:
                                  ((rcCollectionItem.status == 'success') ||
                                      (index == 0 && hasUnique))
                                  ? const Color(0xff08D010)
                                  : index == 0
                                  ? const Color(0xffFF831B)
                                  : Colors.grey,
                            ),
                            child: Center(
                              child: Image(
                                image: AssetImage(
                                  ((rcCollectionItem.status == 'success') ||
                                          (index == 0 && hasUnique))
                                      ? "assets/icons/done_ic.png"
                                      : "assets/icons/barcode.png",
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Text("Товар:", style: AppTextStyles.s12cTPfw600),

                    Expanded(
                      flex: 1,
                      child: Text(
                        maxLines: 3,
                        rcCollectionItem.product!.title!,
                        style: AppTextStyles.s12cTPfw400,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      rcCollectionItem.expireDate!.formattedDate,
                      style: AppTextStyles.s12cTPfw600,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "x${rcCollectionItem.count}",
                              style: AppTextStyles.s30cTPfw500,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onLongPress: () => onLongPress(),
                          onDoubleTap: () async {
                            if (hasUnique) {
                              int barcode = await getBarcodeBSh(context);

                              if (barcode.toString() ==
                                  rcCollectionItem.product!.barcode
                                      .toString()) {
                                onDoubleTap();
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
                                  ((rcCollectionItem.status == 'success') ||
                                      (index == 0 && hasBarcode))
                                  ? const Color(0xff08D010)
                                  : (index == 0 && hasUnique)
                                  ? const Color(0xffFF831B)
                                  : Colors.grey,
                            ),
                            child: Center(
                              child: Image(
                                image: AssetImage(
                                  ((rcCollectionItem.status == 'success') ||
                                          (index == 0 && hasBarcode))
                                      ? "assets/icons/done_ic.png"
                                      : "assets/icons/barcode.png",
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
      ),
    );
  }
}
