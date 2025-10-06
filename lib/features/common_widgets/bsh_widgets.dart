import 'package:flutter/material.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/text_field_widget.dart';

Future<int> getBarcodeBSh(BuildContext context) async {
  TextEditingController barcodeController = TextEditingController();
  int? result;

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return Container(
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFieldWidget(
              controller: barcodeController,
              hintText: 'Введите штрих-код',
              textInputType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            AnimationButtonEffect(
              onTap: () {
                if (barcodeController.text.isNotEmpty) {
                  result = int.tryParse(barcodeController.text);
                  Navigator.pop(context);
                }
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xffff821a), Color(0xffff3300)],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Проверьте штрих-код",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      fontFamily: "Sans",
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      );
    },
  );

  return result ?? 0;
}
