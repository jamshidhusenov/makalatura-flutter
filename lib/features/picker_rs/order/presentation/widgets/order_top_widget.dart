import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/picker_rs/home/data/remote/models/n_model.dart';
import 'package:makalatura/features/picker_rs/home/domain/entities/order_model.dart';
import 'package:makalatura/features/picker_rs/order/presentation/widgets/date_time_timer_widget.dart';

class OrderTopWidget extends StatelessWidget {
  final Orders orders;
  final OrderProducts products;
  const OrderTopWidget({
    super.key,
    required this.orders,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130.h,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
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
                spreadRadius: 0,
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              orders.id.toString(),
                              style: AppTextStyles.s16cPfw600,
                            ),
                            const SizedBox(width: 9),
                            Text(
                              "${orders.count.toString()} товаров",
                              style: AppTextStyles.s12cTSfw400,
                            ),
                          ],
                        ),
                        const Text(
                          "Время поступление:",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0xffFF831B),
                          ),
                        ),
                        Text(
                          DateTimeService.formatDayTime(orders.createdAt),
                          style: AppTextStyles.s12cTPfw500,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Начало сборки:",
                              style: AppTextStyles.s12cPfw400,
                            ),
                            const SizedBox(width: 9),
                            Text(
                              DateTimeService.formatTimeOnly(
                                orders.collectStartTime,
                              ),
                              style: AppTextStyles.s10HourStyleBlack,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              "Время сборки:",
                              style: AppTextStyles.s12cPfw400,
                            ),
                            const SizedBox(width: 9),
                            Text(
                              DateTimeService.differenceInMinutes(
                                orders.collectStartTime,
                                orders.collectEndTime,
                              ),
                              style: AppTextStyles.s10HourStyleBlack,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              "Конец сборки:",
                              style: AppTextStyles.s12cPfw400,
                            ),
                            const SizedBox(width: 9),
                            Text(
                              DateTimeService.formatTimeOnly(
                                orders.collectEndTime,
                              ),
                              style: AppTextStyles.s10HourStyleBlack,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DateTimeTimerWidget(
                          targetTime: DateTime.now(),
                          greenColor: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Row(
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
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          "${products.collectionItems?.length} ${getTovarString(products.collectionItems!.length)}",
                          style: AppTextStyles.s12cTSfw400,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffDADADA),
                          width: 1,
                        ),
                        color: const Color(0xffF2F2F2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          "${products.collectionItems!.length - products.collectionItems!.where((e) => e.status == "success").length} ${getTovarString(products.collectionItems!.length - products.collectionItems!.where((e) => e.status == "success").length)}",
                          style: AppTextStyles.s12cPfw400,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffDADADA),
                          width: 1,
                        ),
                        color: const Color(0xffF2F2F2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          "${products.collectionItems!.where((e) => e.status == "success").length} ${getTovarString(products.collectionItems!.where((e) => e.status == "success").length)}",
                          style: AppTextStyles.s12cTgreenfw400,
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
    );
  }
}
