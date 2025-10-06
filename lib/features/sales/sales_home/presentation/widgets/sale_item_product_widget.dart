import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:octo_image/octo_image.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_item_model.dart';

class SaleItemProductWidget extends StatelessWidget {
  final SaleOrderItem item;

  const SaleItemProductWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 1,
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
                                item.storageItem ?? "",
                                style: AppTextStyles.s38cTPfw500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onDoubleTap: () async {},
                            child: Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: AppColors.textGreen,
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
                              "x${item.quantity}",
                              style: AppTextStyles.s30cTPfw500,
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
