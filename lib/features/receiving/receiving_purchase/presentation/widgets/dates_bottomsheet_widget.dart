import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/date_picker.dart';
import 'package:flutter_holo_date_picker/i18n/date_picker_i18n.dart';
import 'package:intl/intl.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/receiving/receiving_purchase/data/remote/models/receiving_item_model.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/text_field_widget.dart';

Future<dynamic> showDatesBSh(
  BuildContext newContext,
  ReceivingItem receivingItem,
) {
  TextEditingController commentController = TextEditingController();

  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  TextEditingController num3 = TextEditingController();

  DateTime? dateExpire1;
  DateTime? dateExpire2;
  DateTime? dateExpire3;

  return showModalBottomSheet(
    isDismissible: false,
    isScrollControlled: true,
    context: newContext,
    builder: (builder) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          return Container(
            height: 375 + MediaQuery.of(context).viewInsets.bottom,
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Подробная по продукте',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                TextFieldWidget(
                  controller: commentController,
                  hintText: 'Оставьте комментарию',
                  textInputType: TextInputType.text,
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: AnimationButtonEffect(
                        onTap: () async {
                          DateTime? newExpireDate;
                          newExpireDate = await DatePicker.showSimpleDatePicker(
                            context,
                            titleText: "Выберите дату",
                            firstDate: DateTime(2024),
                            lastDate: DateTime(2030),
                            backgroundColor: const Color(0xffff821a),
                            textColor: Colors.white,
                            dateFormat: "dd-MMMM-yyyy",
                            locale: DateTimePickerLocale.ru,
                            looping: true,
                            confirmText: "Oк",
                            cancelText: "Oтменить",
                          );

                          if (newExpireDate != null &&
                              newExpireDate.isAfter(DateTime.now())) {
                            setModalState(() {
                              dateExpire1 = newExpireDate;
                            });
                          } else {
                            ToastUtil.showError(
                              message: "Дата не может быть меньше текущей даты",
                              context: context,
                            );
                          }
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(width: 1, color: AppColors.grey),
                          ),
                          child: Center(
                            child: Text(
                              dateExpire1 == null
                                  ? "Введите дату"
                                  : DateFormat(
                                      'dd.MM.yyyy',
                                    ).format(dateExpire1!),
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox.shrink()),
                    Expanded(
                      flex: 1,
                      child: TextFieldWidget(
                        controller: num1,
                        hintText: 'Количество',
                        textInputType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: AnimationButtonEffect(
                        onTap: () async {
                          DateTime? newExpireDate;
                          newExpireDate = await DatePicker.showSimpleDatePicker(
                            context,
                            titleText: "Выберите дату",
                            firstDate: DateTime(2024),
                            lastDate: DateTime(2030),
                            backgroundColor: const Color(0xffff821a),
                            textColor: Colors.white,
                            dateFormat: "dd-MMMM-yyyy",
                            locale: DateTimePickerLocale.ru,
                            looping: true,
                            confirmText: "Oк",
                            cancelText: "Oтменить",
                          );

                          if (newExpireDate != null &&
                              newExpireDate.isAfter(DateTime.now())) {
                            setModalState(() {
                              dateExpire2 = newExpireDate;
                            });
                          } else {
                            ToastUtil.showError(
                              message: "Дата не может быть меньше текущей даты",
                              context: context,
                            );
                          }
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(width: 1, color: AppColors.grey),
                          ),
                          child: Center(
                            child: Text(
                              dateExpire2 == null
                                  ? "Введите дату"
                                  : DateFormat(
                                      'dd.MM.yyyy',
                                    ).format(dateExpire2!),
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox.shrink()),
                    Expanded(
                      flex: 1,
                      child: TextFieldWidget(
                        controller: num2,
                        hintText: 'Количество',
                        textInputType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: AnimationButtonEffect(
                        onTap: () async {
                          DateTime? newExpireDate;
                          newExpireDate = await DatePicker.showSimpleDatePicker(
                            context,
                            titleText: "Выберите дату",
                            firstDate: DateTime(2024),
                            lastDate: DateTime(2030),
                            backgroundColor: const Color(0xffff821a),
                            textColor: Colors.white,
                            dateFormat: "dd-MMMM-yyyy",
                            locale: DateTimePickerLocale.ru,
                            looping: true,
                            confirmText: "Oк",
                            cancelText: "Oтменить",
                          );

                          if (newExpireDate != null &&
                              newExpireDate.isAfter(DateTime.now())) {
                            setModalState(() {
                              dateExpire3 = newExpireDate;
                            });
                          } else {
                            ToastUtil.showError(
                              message: "Дата не может быть меньше текущей даты",
                              context: context,
                            );
                          }
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(width: 1, color: AppColors.grey),
                          ),
                          child: Center(
                            child: Text(
                              dateExpire3 == null
                                  ? "Введите дату"
                                  : DateFormat(
                                      'dd.MM.yyyy',
                                    ).format(dateExpire3!),
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox.shrink()),
                    Expanded(
                      flex: 1,
                      child: TextFieldWidget(
                        controller: num3,
                        hintText: 'Количество',
                        textInputType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          List<int> verifyCounts = [];
                          List<DateTime> expireDates = [];

                          if (num1.text.isNotEmpty && dateExpire1 != null) {
                            verifyCounts.add(int.parse(num1.text));
                            expireDates.add(dateExpire1!);
                          }
                          if (num2.text.isNotEmpty && dateExpire2 != null) {
                            verifyCounts.add(int.parse(num2.text));
                            expireDates.add(dateExpire2!);
                          }
                          if (num3.text.isNotEmpty && dateExpire3 != null) {
                            verifyCounts.add(int.parse(num3.text));
                            expireDates.add(dateExpire3!);
                          }

                          // Kiritilgan ma'lumotlarni tekshirish
                          if (verifyCounts.isEmpty || expireDates.isEmpty) {
                            ToastUtil.showError(
                              message:
                                  "Kamida bitta sana va miqdor kiritilishi kerak!",
                              context: context,
                            );
                            return;
                          }

                          // Miqdorlar yig'indisini tekshirish
                          final totalCount = verifyCounts.fold<int>(
                            0,
                            (sum, count) => sum + count,
                          );

                          if (totalCount != receivingItem.count) {
                            ToastUtil.showError(
                              message:
                                  "Kiritilgan miqdorlar yig'indisi ($totalCount) mahsulot miqdoriga (${receivingItem.count}) teng bo'lishi kerak!",
                              context: context,
                            );
                            return;
                          }

                          // Hammasi to'g'ri bo'lsa
                          Navigator.pop(context);
                          newContext.read<ReceivingPurchaseBloc>().add(
                            VerifyMoreDateReceivingItemEvent(
                              verifyCounts: verifyCounts,
                              receivingItem: receivingItem,
                              expireDates: expireDates,
                              comment: commentController.text.trim(),
                            ),
                          );
                          ToastUtil.showSuccess(
                            message: "Muvaffaqiyatli saqlandi!",
                            context: context,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Добавить',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Отмена',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // CupertinoButton(
                //   onPressed: () {
                //     newContext.read<ReceivingPurchaseBloc>().add(
                //           ListPurchasesEvent(),
                //         );
                //     Navigator.pop(context);
                //   },
                //   child: Text("data"),
                // ),
              ],
            ),
          );
        },
      );
    },
  );
}

//  ReceivingItem receivingItem,
