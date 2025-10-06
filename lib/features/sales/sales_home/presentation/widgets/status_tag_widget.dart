import 'package:flutter/material.dart';

class StatusTagWidget extends StatelessWidget {
  final String text;

  const StatusTagWidget({
    super.key,
    required this.text,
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
        text,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }
}
