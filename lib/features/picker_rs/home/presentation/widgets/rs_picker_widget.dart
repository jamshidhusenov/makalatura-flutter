import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/rs_order_model.dart';
import 'package:makalatura/features/picker_rs/order/presentation/pages/order_products_page.dart';

class RsSborkaWidget extends StatelessWidget {
  final RsPickerModel order;

  const RsSborkaWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (true) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RsPickerItemPage(id: order.id.toString()),
            ),
          );
        }
      },
      child: Container(
        height: 90.h,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xffA6B6C8).withValues(alpha: 0.24),
            width: 0.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff7090B0).withValues(alpha: 0.08),
              offset: const Offset(0, 8),
              blurRadius: 16,
              spreadRadius: 3,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 66.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      Text(
                        order.id.toString(),
                        style: AppTextStyles.s16cPfw600,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        "${order.count.toString()} товаров",
                        style: AppTextStyles.s12cTSfw400,
                      ),
                    ],
                  ),
                  Text("Время поступление:", style: AppTextStyles.s12cPfw400),
                  Text(
                    DateTimeService.formatDayTime(order.createdAt),
                    style: AppTextStyles.s10HourStyleBlack,
                  ),
                ],
              ),
            ),
            Text("${order.status}", style: AppTextStyles.s12cTPfw600),
          ],
        ),
      ),
    );
  }
}
