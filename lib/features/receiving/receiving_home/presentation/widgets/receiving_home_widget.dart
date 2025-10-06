import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/receiving/receiving_home/data/remote/models/receiving_model.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/manager/receiving_home_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/pages/receiving_purchases_page.dart';

class ReceivingHomeWidget extends StatefulWidget {
  const ReceivingHomeWidget({
    super.key,
    required this.order,
    required this.onTap,
    required this.context,
  });

  final ReceivingModel order;
  final bool onTap;
  final BuildContext context;

  @override
  State<ReceivingHomeWidget> createState() => _ReceivingHomeWidgetState();
}

class _ReceivingHomeWidgetState extends State<ReceivingHomeWidget> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onTap) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ReceivingPurchasesPage(order: widget.order),
            ),
          ).whenComplete(() {
            widget.context.read<ReceivingHomeBloc>().add(ReceivingWaitEvent());
          });
        }
      },
      child: Container(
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
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10.w,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    widget.order.isReturn == false
                        ? widget.order.supplier ?? ""
                        : widget.order.origin ?? "",
                    style: AppTextStyles.s16cPfw600,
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
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        "${widget.order.count} ${getTovarString(widget.order.count!)}",
                        style: AppTextStyles.s14cTHfw600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Номер заказа - ${widget.order.isReturn == false ? widget.order.purchase ?? "" : widget.order.checkNumber ?? ""}",
                  style: AppTextStyles.s14cPfw600,
                ),
                Row(
                  children: [
                    Text(
                      DateTimeService.formatDayTime(widget.order.purchaseDate),
                      style: AppTextStyles.s12cTPfw600,
                    ),
                  ],
                ),
              ],
            ),
            if (widget.order.parent != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Дог. - ${widget.order.parent!}",
                        style: AppTextStyles.s14cTPfw600,
                      ),
                      Text(
                        DateTimeService.formatDayTime(
                          widget.order.parentContractDate,
                        ),
                        style: AppTextStyles.s12cTPfw600,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.order.isDirect == true)
                        Text("Прямая DS", style: AppTextStyles.s14cTPfw600),
                      Container(
                        width: 79,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.textGreen,
                            width: 1,
                          ),
                          color: AppColors.textGreen,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            "Одобрено",
                            style: AppTextStyles.s12cWfw600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            else
              Text("Возврат", style: AppTextStyles.s14cTPfw600),
          ],
        ),
      ),
    );
  }
}
