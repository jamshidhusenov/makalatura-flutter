import 'package:flutter/material.dart';
import 'package:makalatura/features/account/presentation/widgets/card_info_widget.dart';
import 'package:makalatura/features/account/presentation/widgets/settings_options_widget.dart';

class CardSettingsBottomSheet extends StatelessWidget {
  final String cardNumber;
  final String cardType;
  final bool isMain;
  final BuildContext newContext;

  const CardSettingsBottomSheet({
    super.key,
    required this.cardNumber,
    required this.cardType,
    required this.isMain,
    required this.newContext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle line at top
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Title and close button
          Row(
            children: [
              const Text(
                'Настройки карты',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Card Info
          CardInfoWidget(cardNumber: cardNumber, cardType: cardType),
          const SizedBox(height: 20),
          // Settings Options
          SettingsOptionsWidget(
            cardNumber: cardNumber,
            cardType: cardType,
            isMain: isMain,
            myContext: newContext,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
