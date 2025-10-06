// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:makalatura/core/theme/app_text_styles.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_bloc.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_event.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_state.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/widgets/user_type_bottom_sheet.dart';

// class UserTypeButtonWidget extends StatelessWidget {
//   const UserTypeButtonWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SalesBloc, SalesState>(
//       buildWhen: (previous, current) =>
//           current is UserTypeSelected || current is UserTypesLoaded,
//       builder: (context, state) {
//         String buttonText = 'Добавить новый заказ';
//         if (state is UserTypeSelected) {
//           buttonText = 'Выбран: ${state.selectedTitle}';
//         }

//         return ElevatedButton(
//           onPressed: () async {
//             context.read<SalesBloc>().add(GetUserTypesEvent());
//             final userTypeId = await showModalBottomSheet<int>(
//               backgroundColor: Colors.white,
//               context: context,
//               isScrollControlled: true,
//               shape: const RoundedRectangleBorder(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               builder: (context) => BlocProvider.value(
//                 value: context.read<SalesBloc>(),
//                 child: const UserTypeBottomSheet(),
//               ),
//             );
//             if (context.mounted) {
//               context.read<SalesBloc>().add(GetSalesEvent());
//             }
//             print("ID:--------- $userTypeId");
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.deepOrange,
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           child: Text(
//             buttonText,
//             style: AppTextStyles.s14cWfw500,
//           ),
//         );
//       },
//     );
//   }
// }
