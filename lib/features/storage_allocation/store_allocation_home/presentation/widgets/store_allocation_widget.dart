import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makalatura/core/services/logger_service.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/data/remote/models/store_allocation_model.dart';
import 'package:makalatura/features/storage_allocation/store_allocation_home/presentation/pages/store_item_page.dart';
import '../manager/store_allocation_bloc.dart';

class StoreAllocationWidget extends StatefulWidget {
  const StoreAllocationWidget({
    super.key,
    required this.bContext,
    required this.order,
  });

  final BuildContext bContext;
  final StoreAllocationModel order;

  @override
  State<StoreAllocationWidget> createState() => _StoreAllocationWidgetState();
}

class _StoreAllocationWidgetState extends State<StoreAllocationWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => StoreItemPage(order: widget.order)),
        ).then((value) {
          // ignore: use_build_context_synchronously
          context.read<StoreAllocationBloc>().add(GetStoreAllocationsEvent());
        });
      },
      child: Container(
        padding: const EdgeInsets.only(
          right: 12,
          left: 12,
          top: 25,
          bottom: 25,
        ),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    "Номер заказа : ${widget.order.id}",
                    style: AppTextStyles.s16cPfw600,
                    maxLines: 1,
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
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text(
            //       "Номер заказа - ${widget.order.purchase}",
            //       style: AppTextStyles.s14cPfw600,
            //     ),
            //     Row(
            //       children: [
            //         Text(
            //           DateTimeService.formatDayTime(widget.order.purchaseDate),
            //           style: AppTextStyles.s10HourStyleBlack,
            //         ),
            //       ],
            //     )
            //   ],
            // ),
            // if (widget.order.parent != null)
            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text(
            //         "Дог. - ${widget.order.parent!}",
            //         style: AppTextStyles.s14cTPfw600,
            //       ),
            //       Text(
            //         DateTimeService.formatDayTime(
            //             widget.order.parentContractDate),
            //         style: AppTextStyles.s10HourStyleBlack,
            //       ),
            //     ],
            //   ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text(
            //       "Доп. Дог. - ${widget.order.contract}",
            //       style: AppTextStyles.s14cTPfw600,
            //     ),
            //     Row(
            //       children: [
            //         Text(
            //           DateTimeService.formatDayTime(widget.order.contractDate),
            //           style: AppTextStyles.s10HourStyleBlack,
            //         ),
            //       ],
            //     )
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
