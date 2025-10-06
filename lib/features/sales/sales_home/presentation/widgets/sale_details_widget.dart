import 'package:flutter/material.dart';
import 'package:makalatura/features/sales/sales_home/presentation/widgets/status_tag_widget.dart';

class SaleDetailsWidget extends StatelessWidget {
  final dynamic sale;

  const SaleDetailsWidget({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const Icon(Icons.access_time, size: 16, color: Colors.grey),
          const SizedBox(width: 4),
          Text(
            '${sale.createdAt.hour}:${sale.createdAt.minute}, ${sale.createdAt.day}.${sale.createdAt.month}.${sale.createdAt.year}',
            style: const TextStyle(color: Colors.grey),
          ),
          const Spacer(),
          const StatusTagWidget(text: 'Yaratilgan'),
        ],
      ),
    );
  }
}
