// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:sms_autofill/sms_autofill.dart';
// import 'package:xolodilnik/application/profile/profile_bloc.dart';
// import 'package:xolodilnik/domain/models/auth/auth.dart';
// import 'package:xolodilnik/presentation/auth/components/count_down_comp.dart';
// import 'package:xolodilnik/presentation/auth/components/custom_pin_put.dart';
// import 'package:xolodilnik/presentation/auth/login_page.dart';
// import 'package:xolodilnik/presentation/component/custom_button.dart';
// import 'package:xolodilnik/presentation/component/custom_text_field.dart';
// import 'package:xolodilnik/presentation/styles/theme.dart';
// import 'package:xolodilnik/presentation/styles/theme_wrapper.dart';
// import 'package:xolodilnik/utils/extensions.dart';

// class AddPaymentPage extends StatefulWidget {
//   const AddPaymentPage({super.key});

//   @override
//   State<AddPaymentPage> createState() => _AddPaymentPageState();
// }

// class _AddPaymentPageState extends State<AddPaymentPage> {
//   late final TextEditingController cardNumberController;
//   late final TextEditingController expiryController;
//   late final TextEditingController cvvController;
//   bool isCardPayment = false;
//   bool isSentSms = false;
//   late final TextEditingController _smsController;
//   late final FocusNode focusNode;
//   late final FocusNode expiryFocusNode;
//   String codeValue = '';

//   int refresh = 0;

//   void verify(BuildContext context) {
//     context.read<ProfileBloc>().add(
//           ProfileEvent.verifyCard(
//             request: CardModel((b) => b..otpCode = codeValue),
//             onDone: () {
//               context.read<ProfileBloc>().add(const ProfileEvent.getProfile());
//               Navigator.pop(context);
//             },
//           ),
//         );
//   }

//   @override
//   void initState() {
//     cardNumberController = TextEditingController();
//     expiryController = TextEditingController();
//     cvvController = TextEditingController();
//     _smsController = TextEditingController();
//     focusNode = FocusNode();
//     expiryFocusNode = FocusNode();
//     super.initState();
//   }

//   String? _getCardType(String number) {
//     if (number.startsWith('4')) {
//       return 'visa';
//     } else if (number.startsWith('5')) {
//       return 'mastercard';
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ThemeWrapper(
//       builder: (context, colors, fonts, icons, controller) {
//         return Scaffold(
//           backgroundColor: colors.shade0,
//           appBar: AppBar(
//             backgroundColor: colors.shade0,
//             surfaceTintColor: colors.shade0,
//             elevation: 0,
//             title: Text(
//               "add_card".tr(),
//               style: fonts.headingH6Medium,
//             ),
//             leading: IconButton(
//               icon: icons.crossO.svg(height: 24.r, width: 24.r),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ),
//           body: Padding(
//             padding: EdgeInsets.all(16.r),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ListView(
//                     children: [
//                       CustomTextField(
//                         controller: cardNumberController,
//                         title: "card_number".tr(),
//                         keyboardType: TextInputType.number,
//                         maxLength: 19,
//                         formatter: [
//                           FilteringTextInputFormatter.digitsOnly,
//                           CardNumberFormatter(),
//                         ],
//                         onChanged: (value) {
//                           final cardType = _getCardType(value);
//                           setState(() {
//                             isCardPayment = cardType != null;
//                           });
//                           if (value.length > 18) {
//                             FocusScope.of(context)
//                                 .requestFocus(expiryFocusNode);
//                           }
//                         },
//                         suffixIcon: isCardPayment
//                             ? _getCardType(cardNumberController.text) == 'visa'
//                                 ? icons.visa.svg(
//                                     height: 24.r,
//                                     width: 24.r,
//                                     color: colors.primary500)
//                                 : icons.mastercard
//                                     .svg(height: 24.r, width: 24.r)
//                             : null,
//                       ),
//                       16.h.verticalSpace,
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomTextField(
//                               controller: expiryController,
//                               title: "expiry".tr(),
//                               focusNode: expiryFocusNode,
//                               keyboardType: TextInputType.number,
//                               maxLength: 5,
//                               hintText: "card_mm_yy".tr(),
//                               onChanged: (value) {
//                                 setState(() {});
//                               },
//                               formatter: [
//                                 FilteringTextInputFormatter.digitsOnly,
//                                 CardMMYYFormatter(),
//                               ],
//                             ),
//                           ),
//                           16.w.horizontalSpace,
//                           // if (isCardPayment) ...[
//                           //   Expanded(
//                           //     child: CustomTextField(
//                           //       controller: cvvController,
//                           //       title: "CVV",
//                           //       keyboardType: TextInputType.number,
//                           //       maxLength: 3,
//                           //       maxLines: 1,
//                           //       obscureText: true,
//                           //       onChanged: (value) {
//                           //         setState(() {});
//                           //       },
//                           //     ),
//                           //   ),
//                           // ] else
//                           const Spacer(),
//                         ],
//                       ),
//                       if (isSentSms) ...[
//                         8.h.verticalSpace,
//                         Text(
//                           "enter_code_we_sent_to_your_number".tr(),
//                           style: fonts.paragraphP2Medium.copyWith(
//                             color: colors.neutral600,
//                           ),
//                         ),
//                         4.h.verticalSpace,
//                         SizedBox(
//                           height: 50.h,
//                           child: CustomPinFieldAutoFill(
//                             keyboardType: TextInputType.phone,
//                             controller: _smsController,
//                             currentCode: codeValue,
//                             focusNode: focusNode,
//                             cursor: Cursor(
//                               width: 2.w,
//                               height: 22.h,
//                               color: colors.shade100,
//                               radius: Radius.circular(1.r),
//                               enabled: true,
//                             ),
//                             codeLength: 6,
//                             decoration: BoxLooseDecoration(
//                               gapSpace: 8.w,
//                               textStyle: fonts.paragraphP1Medium,
//                               strokeColorBuilder: CustomColorBuilder(
//                                 colors.neutral50,
//                                 colors.shade100,
//                               ),
//                               strokeWidth: 1.w,
//                             ),
//                             onCodeChanged: (code) {
//                               codeValue = code.toString();
//                               if (codeValue.length == 6) {
//                                 verify(context);
//                               }
//                               setState(() {});
//                             },
//                           ),
//                         ),
//                         16.h.verticalSpace,
//                         SizedBox(
//                           width: 160.w,
//                           child: CountDownComp(
//                             seconds: 59,
//                             refresh: refresh,
//                             isDisable: cardNumberController.text.length > 19 &&
//                                 expiryController.text.length < 5,
//                             isSentSms: isSentSms,
//                             onTap: () async {
//                               SmsAutoFill().getAppSignature.then(
//                                 (value) {
//                                   _sendSms(value);
//                                 },
//                               );
//                             },
//                           ),
//                         )
//                       ],
//                     ],
//                   ),
//                 ),
//                 CustomButton(
//                   onPressed: () {
//                     // Handle save card logic here

//                     if (!isSentSms) {
//                       _sendSms(_smsController.text);
//                     } else {
//                       verify(context);
//                     }
//                   },
//                   isDisabled: (!isSentSms &&
//                           !(cardNumberController.text.length > 18 &&
//                               expiryController.text.length > 4)) ||
//                       (isSentSms && codeValue.length != 6),
//                   title: isSentSms ? 'add'.tr() : 'get_code'.tr(),
//                   titleStyle:
//                       fonts.paragraphP1SemiBold.copyWith(color: colors.shade0),
//                 ),
//                 (MediaQuery.of(context).padding.bottom + 4.h).verticalSpace,
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _sendSms(String value) {
//     context.read<ProfileBloc>().add(
//           ProfileEvent.createCard(
//             request: CardModel(
//               (b) => b
//                 ..cardNumber = cardNumberController.text.replaceAll(" ", "")
//                 ..expireDate =
//                     expiryController.text.split("/").reversed.join(""),
//               // ..cvv = cvvController.text,
//             ),
//             onDone: () {
//               isSentSms = true;
//               setState(() {});

//               Future.delayed(const Duration(milliseconds: 10), () {
//                 refresh++;
//                 setState(() {});
//                 FocusScope.of(context).requestFocus(focusNode);
//               });
//             },
//           ),
//         );
//   }

//   @override
//   void dispose() {
//     cardNumberController.dispose();
//     expiryController.dispose();
//     cvvController.dispose();
//     super.dispose();
//   }
// }
