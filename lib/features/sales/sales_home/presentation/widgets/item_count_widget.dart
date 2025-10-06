import 'package:flutter/material.dart';

class ItemCountWidget extends StatelessWidget {
  final int count;

  const ItemCountWidget({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$count товаров',
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }
}
