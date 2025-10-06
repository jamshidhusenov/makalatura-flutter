import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makalatura/core/services/date_time_service.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/rs_receiving_allocation/data/remote/models/rs_model.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/pages/rs_item_page.dart';

class RsHomeWidget extends StatefulWidget {
  const RsHomeWidget({
    super.key,
    required this.rsAllocationModel,
    required this.onTap,
  });

  final RsAllocationModel rsAllocationModel;
  final bool onTap;

  @override
  State<RsHomeWidget> createState() => _RsHomeWidgetState();
}

class _RsHomeWidgetState extends State<RsHomeWidget> {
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
              builder: (_) =>
                  RsItemPage(rsId: widget.rsAllocationModel.id.toString()),
            ),
          );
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
          spacing: 10.w,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    widget.rsAllocationModel.supplier ?? "",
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
                        "${widget.rsAllocationModel.count} ${getTovarString(widget.rsAllocationModel.count!)}",
                        style: AppTextStyles.s14cTHfw600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            widget.rsAllocationModel.purchase != null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Номер заказа - ${widget.rsAllocationModel.purchase}",
                        style: AppTextStyles.s14cPfw600,
                      ),
                      Row(
                        children: [
                          Text(
                            DateTimeService.formatDayTime(
                              widget.rsAllocationModel.purchaseDate,
                            ),
                            style: AppTextStyles.s12cTPfw600,
                          ),
                        ],
                      ),
                    ],
                  )
                : Text(
                    "Возврат ${widget.rsAllocationModel.checkNumber}",
                    style: AppTextStyles.s14cPfw600.copyWith(color: Colors.red),
                  ),
            if (widget.rsAllocationModel.parent != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Дог. - ${widget.rsAllocationModel.parent!}",
                    style: AppTextStyles.s14cTPfw600,
                  ),
                  Text(
                    DateTimeService.formatDayTime(
                      widget.rsAllocationModel.parentContractDate,
                    ),
                    style: AppTextStyles.s12cTPfw600,
                  ),
                ],
              )
            else
              Text("С/Ф -", style: AppTextStyles.s14cTPfw600),
          ],
        ),
      ),
    );
  }
}
