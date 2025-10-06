import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:octo_image/octo_image.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_item_model.dart';

class StoreItemWidget extends StatelessWidget {
  final StockStorageInputAllocation stockStorageAllocation;

  final int index;
  final int itemNumber;
  final bool hasBarcode;
  final bool hasUnique;

  const StoreItemWidget({
    super.key,
    required this.stockStorageAllocation,
    required this.index,
    required this.hasBarcode,
    required this.hasUnique,
    required this.itemNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: stockStorageAllocation.status == "success" ? 0.8 : 1,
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
                          builder: (context) => ImageZoomDialog(
                            image: stockStorageAllocation.product!.image,
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: const Color(0xff697D95).withValues(alpha: 0.4),
                        ),
                        child: OctoImage(
                          height: 210.h,
                          width: (MediaQuery.of(context).size.width - 42) / 2,
                          image: stockStorageAllocation.product!.image != null
                              ? NetworkImage(
                                  stockStorageAllocation.product!.image!,
                                )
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
                        height: 180.h,
                        width: (MediaQuery.of(context).size.width - 42) / 2,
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
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Ячейка:", style: AppTextStyles.s12cTPfw600),
                    Row(
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${stockStorageAllocation.storage}',
                              style: AppTextStyles.s38cTPfw500,
                            ),
                          ),
                        ),
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color:
                                ((stockStorageAllocation.status == 'success') ||
                                    (index == 0 && hasUnique))
                                ? const Color(0xff08D010)
                                : index == 0
                                ? const Color(0xffFF831B)
                                : Colors.grey,
                          ),
                          child: Center(
                            child: Image(
                              image: AssetImage(
                                ((stockStorageAllocation.status == 'success') ||
                                        (index == 0 && hasUnique))
                                    ? "assets/icons/done_ic.png"
                                    : "assets/icons/barcode.png",
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text("Товар:", style: AppTextStyles.s12cTPfw600),
                    Expanded(
                      child: Text(
                        stockStorageAllocation.product!.title!,
                        style: AppTextStyles.s12cTPfw500,
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "x${stockStorageAllocation.allocatedQuantity}",
                              style: const TextStyle(
                                fontSize: 35,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color:
                                ((stockStorageAllocation.status == 'success') ||
                                    (index == 0 && hasBarcode))
                                ? const Color(0xff08D010)
                                : (index == 0 && hasUnique)
                                ? const Color(0xffFF831B)
                                : Colors.grey,
                          ),
                          child: Center(
                            child: Image(
                              image: AssetImage(
                                ((stockStorageAllocation.status == 'success') ||
                                        (index == 0 && hasBarcode))
                                    ? "assets/icons/done_ic.png"
                                    : "assets/icons/barcode.png",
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
