import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/text_formatters.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/camera_common/camera_comment_page.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/manager/receiving_purchase_bloc.dart';
import 'package:makalatura/features/receiving/receiving_purchase/presentation/widgets/text_field_widget.dart';

Future<dynamic> showBSh(
  BuildContext newContext,
  TextEditingController invoiceController,
  TextEditingController numberAvtoController,
  TextEditingController nameDriverController,
) {
  // ignore: unused_local_variable
  DateTime? invoiceDate = DateTime.now();

  // // ignore: unused_local_variable
  // File? image1;

  // // ignore: unused_local_variable
  // File? image2;

  // // ignore: unused_local_variable
  // File? image3;

  // ignore: unused_local_variable
  int numCamera = 1;

  bool legalPerson = false;

  final maskFormatter1 = MaskTextInputFormatter(
    mask: '## A ### AA',
  ); // 01 A 123 AA
  final maskFormatter2 = MaskTextInputFormatter(
    mask: '## ### AAA',
  ); // 01 A 123 AA

  List<File> imageFile1 = [];
  List<File> imageFile2 = [];
  List<File> imageFile3 = [];

  Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<bool> handleCameraPermission() async {
    final hasPermission = await requestCameraPermission();
    if (hasPermission) {
      return true;
    } else {
      showDialog(
        context: newContext,
        builder: (context) => AlertDialog(
          title: const Text('Разрешение камеры'),
          content: const Text(
            'Для фотографирования товаров необходим доступ к камере. Пожалуйста, предоставьте разрешение в настройках.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
            TextButton(
              onPressed: () => openAppSettings(),
              child: const Text('Настройки'),
            ),
          ],
        ),
      );

      return false;
    }
  }

  Future<void> pickImage(
    int buttonIndex,
    StateSetter setModalState,
    BuildContext bcnotext,
  ) async {
    if (await handleCameraPermission()) {
      if (buttonIndex == 1) {
        if (imageFile1.isEmpty) {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(builder: (context) => const CameraScreen()),
          );

          if (result != null && result is List<File>) {
            imageFile1 = result;
          }
          numCamera = 2;
        } else {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(
              builder: (context) => CameraScreen(initialImages: imageFile1),
            ),
          );

          if (result != null && result is List<File>) {
            imageFile1 = result;
          }
        }
      } else if (buttonIndex == 2) {
        if (imageFile2.isEmpty) {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(builder: (context) => const CameraScreen()),
          );

          if (result != null && result is List<File>) {
            imageFile2 = result;
          }
          numCamera = 3;
        } else {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(
              builder: (context) => CameraScreen(initialImages: imageFile2),
            ),
          );

          if (result != null && result is List<File>) {
            imageFile2 = result;
          }
        }
      } else {
        if (imageFile3.isEmpty) {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(builder: (context) => const CameraScreen()),
          );

          if (result != null && result is List<File>) {
            imageFile3 = result;
          }
        } else {
          final result = await Navigator.push(
            bcnotext,
            MaterialPageRoute(
              builder: (context) => CameraScreen(initialImages: imageFile3),
            ),
          );

          if (result != null && result is List<File>) {
            imageFile3 = result;
          }
        }
      }
      setModalState(() {});
    }
  }

  return showModalBottomSheet(
    isDismissible: false,
    isScrollControlled: true,
    context: newContext,
    builder: (builder) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          return Container(
            height: 375 + MediaQuery.of(context).viewInsets.bottom,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 10.w,
                  children: [
                    Text(
                      "Заполните все поля",
                      style: AppTextStyles.s14cTPfw500,
                    ),
                  ],
                ),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.end,
                //   children: [
                //     const Spacer(),
                //     IconButton(
                //         onPressed: () {}, icon: const Icon(Icons.info_outline))
                //   ],
                // ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: SizedBox(
                        height: 44,
                        child: TextFieldWidget(
                          controller: invoiceController,
                          hintText: 'Номер счета-фактуры',
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 3,
                      child: AnimationButtonEffect(
                        onTap: () async {
                          DateTime? newInvoiceDate;
                          newInvoiceDate =
                              await DatePicker.showSimpleDatePicker(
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

                          setModalState(() {
                            invoiceDate = newInvoiceDate;
                          });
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
                              invoiceDate == null
                                  ? "Введите дату"
                                  : DateFormat(
                                      'dd.MM.yyyy',
                                    ).format(invoiceDate!),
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
                    const SizedBox(width: 16),
                    AnimationButtonEffect(
                      onTap: () => pickImage(1, setModalState, context),
                      child: SizedBox(
                        width: 54,
                        height: 54,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: imageFile1.isEmpty
                                    ? AppColors.primary
                                    : AppColors.textGreen,
                              ),
                              child: Center(
                                child: Image(
                                  image: AssetImage(
                                    (imageFile1.isEmpty)
                                        ? "assets/icons/camera_Add.png"
                                        : "assets/icons/done_ic.png",
                                  ),
                                ),
                              ),
                            ),
                            if (imageFile1.isNotEmpty)
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Spacer(),
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            imageFile1.length.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: AnimationButtonEffect(
                        onTap: () {
                          setModalState(() {
                            legalPerson = false;
                            numberAvtoController.clear();
                          });
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: legalPerson
                                ? AppColors.white
                                : AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: legalPerson
                                  ? AppColors.grey
                                  : AppColors.primary,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Физ. лицо",
                              style: TextStyle(
                                fontSize: 12,
                                color: legalPerson
                                    ? AppColors.black
                                    : AppColors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 3,
                      child: AnimationButtonEffect(
                        onTap: () {
                          setModalState(() {
                            legalPerson = true;
                            numberAvtoController.clear();
                          });
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: legalPerson
                                ? AppColors.primary
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 1,
                              color: legalPerson
                                  ? AppColors.primary
                                  : AppColors.grey,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Юр. лицо",
                              style: TextStyle(
                                fontSize: 12,
                                color: legalPerson
                                    ? AppColors.white
                                    : AppColors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 5,
                      child: SizedBox(
                        height: 44,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: numberAvtoController,
                            maxLines: 1,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z0-9]'),
                              ),
                              legalPerson ? maskFormatter2 : maskFormatter1,
                              UpperCaseTextFormatter(),
                            ],
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              hintText: legalPerson
                                  ? "01 123 AAA"
                                  : "01 A 123 AA",
                              hintStyle: AppTextStyles.s14cTHfw400,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 5,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: AppColors.grey,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: AppColors.primary,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    AnimationButtonEffect(
                      onTap: () => pickImage(2, setModalState, context),
                      child: SizedBox(
                        width: 54,
                        height: 54,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: (numCamera != 2 && imageFile2.isEmpty)
                                    ? AppColors.grey
                                    : imageFile2.isEmpty
                                    ? AppColors.primary
                                    : AppColors.textGreen,
                              ),
                              child: Center(
                                child: Image(
                                  image: AssetImage(
                                    (imageFile2.isEmpty)
                                        ? "assets/icons/camera_Add.png"
                                        : "assets/icons/done_ic.png",
                                  ),
                                ),
                              ),
                            ),
                            if (imageFile2.isNotEmpty)
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Spacer(),
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            imageFile2.length.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: SizedBox(
                        height: 44,
                        //
                        child: TextFieldWidget(
                          controller: nameDriverController,
                          hintText: 'Имя водителя',
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    AnimationButtonEffect(
                      onTap: () => pickImage(3, setModalState, context),
                      child: SizedBox(
                        width: 54,
                        height: 54,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: numCamera != 3
                                    ? AppColors.grey
                                    : imageFile3.isEmpty
                                    ? AppColors.primary
                                    : AppColors.textGreen,
                              ),
                              child: Center(
                                child: Image(
                                  image: AssetImage(
                                    (imageFile3.isEmpty)
                                        ? "assets/icons/camera_Add.png"
                                        : "assets/icons/done_ic.png",
                                  ),
                                ),
                              ),
                            ),
                            if (imageFile3.isNotEmpty)
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      const Spacer(),
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            imageFile3.length.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // ignore: prefer_const_constructors
                Spacer(flex: 2),
                AnimationButtonEffect(
                  onTap: () {
                    if (invoiceDate != null &&
                        invoiceController.text.isNotEmpty &&
                        imageFile1.isNotEmpty &&
                        imageFile2.isNotEmpty &&
                        imageFile3.isNotEmpty &&
                        numberAvtoController.text.isNotEmpty &&
                        nameDriverController.text.isNotEmpty) {
                      Navigator.of(context).pop();
                      newContext.read<ReceivingPurchaseBloc>().add(
                        SendInoviceNumberImagesEvent(
                          invoiceNumber: invoiceController.text.trim(),
                          invoiceDate: invoiceDate!,
                          invoiceImages: imageFile1,
                          carNumber: numberAvtoController.text.trim(),
                          carImage: imageFile2.first,
                          driverName: nameDriverController.text.trim(),
                          driverImage: imageFile3.first,
                        ),
                      );
                    } else {
                      ToastUtil.showError(
                        message: "Заполните предоставленные поля",
                        context: context,
                      );
                    }
                  },
                  child: Container(
                    height: 44,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.primary,
                    ),
                    child: const Center(
                      child: Text(
                        "Подвердить",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          );
        },
      );
    },
  );
}
