import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pin_input_text_field/pin_input_text_field.dart';
import 'package:makalatura/core/constants/colors.dart';
import 'package:makalatura/core/services/formatters.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/utils/toast_util.dart';
import 'package:makalatura/features/account/presentation/manager/account_bloc.dart';
import 'package:makalatura/features/account/presentation/manager/account_event.dart';
import 'package:makalatura/features/account/presentation/manager/account_state.dart';
import 'package:makalatura/features/account/presentation/widgets/card_item_widget.dart';
import 'package:makalatura/features/account/presentation/widgets/custom_pin_put.dart';
import 'package:makalatura/features/account/presentation/widgets/log_out_dialog.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';

class AccountPageForm extends StatefulWidget {
  const AccountPageForm({super.key});

  @override
  State<AccountPageForm> createState() => _AccountPageFormState();
}

class _AccountPageFormState extends State<AccountPageForm> {
  bool isOnline = false;

  @override
  initState() {
    super.initState();
    context.read<AccountBloc>().add(GetAccountInfo());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: SvgPicture.asset("assets/image/xolodilnik_logo.svg"),
      ),
      body: BlocBuilder<AccountBloc, AccountState>(
        builder: (context, state) {
          if (state is AccountLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xffff831b)),
            );
          } else if (state is AccountLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 16.h),
                  child: Center(
                    child: Text(
                      "${state.account.firstName} ${state.account.lastName}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoCard(
                        title: "Информация",
                        children: [
                          _buildInfoRow(
                            "Номер телефона",
                            state.account.phoneNumber.toString(),
                          ),
                          _buildInfoRow("Склад", state.account.warehouse ?? ""),
                          _buildInfoRow(
                            "Должность",
                            state.account.managerName ?? "Worker",
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      state.account.card != null
                          ? CardItemWidget(
                              cardNumber: state.account.card!.cardNumber ?? "",
                              cardType: state.account.card!.cardType ?? "",
                              balance: state.account.card!.balance ?? 0,
                              expireDate:
                                  state.account.card!.expireDate ?? "2912",
                              isMain: true,
                              newContext: context,
                            )
                          : const SizedBox(),
                      state.account.card == null
                          ? _buildAddCardButton(context)
                          : const SizedBox(),
                    ],
                  ),
                ),

                // Padding(
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: AnimationButtonEffect(
                    onTap: () async {
                      await logOutDialog(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.grey.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Выйти из аккаунта",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else if (state is AccountError) {
            return Expanded(
              child: RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () async {
                  context.read<AccountBloc>().add(GetAccountInfo());
                },
                child: ListView(
                  padding: EdgeInsets.all(16.h),
                  children: [Text(state.message.toString())],
                ),
              ),
            );
          } else {
            return const Center(child: Text("State not found"));
          }
        },
      ),
    );
  }

  void _showAddCardDialog(BuildContext myContext) {
    TextEditingController cardNumberController = TextEditingController();
    TextEditingController expiryController = TextEditingController();

    String codeValue = '';
    bool isPinEntered = false;

    final FocusNode focusNode = FocusNode();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, bottomSheetSetState) {
          void sendSms(BuildContext context) {
            String cleanCardNumber = cardNumberController.text
                .replaceAll(' ', '')
                .trim();
            String date = expiryController.text.split("/").reversed.join("");

            context.read<AccountBloc>().add(
              CreateCard(
                cardNumber: int.parse(cleanCardNumber),
                cardDate: date,
                onDone: () {
                  bottomSheetSetState(() {
                    isPinEntered = true;
                  });

                  Future.delayed(const Duration(milliseconds: 10), () {
                    FocusScope.of(context).requestFocus(focusNode);
                  });
                },
                onError: (error) {
                  showToast(error);

                  Navigator.pop(context);
                },
              ),
            );
          }

          void verify(BuildContext context) {
            context.read<AccountBloc>().add(
              VerifyCard(
                smsCode: int.parse(codeValue),
                onDone: () {
                  ToastUtil.showSuccess(
                    message: "Карта успешно добавлена.",
                    context: context,
                  );
                  Navigator.pop(context);
                },
                onError: (error) {
                  showToast(error);

                  Navigator.pop(context);
                },
              ),
            );
          }

          return Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 20,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  if (!isPinEntered) ...[
                    Row(
                      children: [
                        const Text(
                          "Добавить карту",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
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
                    const SizedBox(height: 24),
                    TextField(
                      controller: cardNumberController,
                      keyboardType: TextInputType.number,
                      maxLength: 19,
                      decoration: InputDecoration(
                        labelText: "Номер карты",
                        labelStyle: const TextStyle(color: AppColors.primary),
                        hintText: "0000 0000 0000 0000",
                        prefixIcon: const Icon(
                          Icons.credit_card,
                          color: AppColors.primary,
                        ),
                        counterText: "",
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primary.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.primary.withOpacity(0.05),
                      ),
                      onChanged: (value) {
                        if (value.replaceAll(' ', '').length > 16) {
                          cardNumberController.text = value.substring(
                            0,
                            value.length - 1,
                          );
                          cardNumberController.selection =
                              TextSelection.fromPosition(
                                TextPosition(
                                  offset: cardNumberController.text.length,
                                ),
                              );
                        }
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(16),
                        CardNumberFormatter(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: expiryController,
                      keyboardType: TextInputType.number,
                      maxLength: 5,
                      decoration: InputDecoration(
                        labelText: "Срок действия",
                        labelStyle: const TextStyle(color: AppColors.primary),
                        hintText: "MM/YY",
                        counterText: "",
                        prefixIcon: const Icon(
                          Icons.calendar_today,
                          color: AppColors.primary,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primary.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.primary.withOpacity(0.05),
                      ),
                      onChanged: (value) {
                        if (value.replaceAll('/', '').length > 4) {
                          expiryController.text = value.substring(
                            0,
                            value.length - 1,
                          );
                          expiryController
                              .selection = TextSelection.fromPosition(
                            TextPosition(offset: expiryController.text.length),
                          );
                        }
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                        ExpiryDateFormatter(),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (cardNumberController.text
                                      .replaceAll(' ', '')
                                      .length ==
                                  16 &&
                              expiryController.text
                                      .replaceAll('/', '')
                                      .length ==
                                  4) {
                            sendSms(myContext);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Пожалуйста, заполните все поля правильно",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Продолжить",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Введите PIN-код",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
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
                        const SizedBox(height: 12),
                        Text(
                          "Код подтверждения отправлен на ваш телефон",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 32),
                        Center(
                          child: SizedBox(
                            height: 60.h,
                            child: CustomPinFieldAutoFill(
                              keyboardType: TextInputType.phone,
                              focusNode: focusNode,
                              currentCode: codeValue,
                              decoration: BoxLooseDecoration(
                                strokeColorBuilder: PinListenColorBuilder(
                                  AppColors.primary,
                                  Colors.grey[300]!,
                                ),
                                bgColorBuilder: FixedColorBuilder(
                                  Colors.grey[50]!,
                                ),
                                strokeWidth: 1,
                                radius: Radius.circular(8.r),
                              ),
                              cursor: Cursor(
                                width: 2.w,
                                height: 24.h,
                                color: AppColors.primary,
                                radius: Radius.circular(1.r),
                                enabled: true,
                              ),
                              codeLength: 6,
                              onCodeChanged: (code) {
                                codeValue = code.toString();
                                if (codeValue.length == 6) {
                                  verify(myContext);
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Не получили код?",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                sendSms(context);
                              },
                              child: const Text(
                                "Отправить снова",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () {
                              if (codeValue.length == 6) {
                                verify(context);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              "Подтвердить",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddCardButton(BuildContext newContext) {
    return AnimationButtonEffect(
      onTap: () {
        _showAddCardDialog(newContext);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grey.withOpacity(0.2), width: 1),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: AppColors.primary, size: 20),
            SizedBox(width: 8),
            Text(
              "Добавить карту",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.grey.withOpacity(0.8),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
