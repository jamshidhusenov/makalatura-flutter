import 'package:flutter/material.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/sales/sales_home/presentation/widgets/item_count_widget.dart';
import 'package:makalatura/features/sales/sales_home/presentation/widgets/sale_details_widget.dart';

class SalesListWidget extends StatelessWidget {
  final List<dynamic> sales;

  const SalesListWidget({super.key, required this.sales});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sales.length,
      itemBuilder: (context, index) {
        final sale = sales[index];
        return Card(
          color: AppColors.white,
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            onTap: () {},
            title: Row(
              children: [
                Text(
                  sale.checkNumber,
                  style: const TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(width: 8),
                ItemCountWidget(count: sales.length),
              ],
            ),
            subtitle: SaleDetailsWidget(sale: sale),
          ),
        );
      },
    );
  }
}
