// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_bloc.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_event.dart';
// import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_state.dart';

// class UserTypeBottomSheet extends StatelessWidget {
//   const UserTypeBottomSheet({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.7,
//       minChildSize: 0.5,
//       maxChildSize: 0.9,
//       expand: false,
//       builder: (context, scrollController) => Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       'Выберите тип пользователя',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.close),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//               ],
//             ),
//           ),
//           Expanded(
//             child: BlocBuilder<SalesBloc, SalesState>(
//               builder: (context, state) {
//                 if (state is UserTypesLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 } else if (state is UserTypesLoaded) {
//                   return ListView.builder(
//                     controller: scrollController,
//                     itemCount: state.userTypes.length,
//                     itemBuilder: (context, index) {
//                       final userType = state.userTypes[index];
//                       return ListTile(
//                         onTap: () {
//                           context.read<SalesBloc>().add(
//                                 SelectUserTypeEvent(
//                                 selectedId:  userType.id!, selectedTitle: userType.title!,
//                                 ),
//                               );
//                           Navigator.pop(context, userType.id);
//                         },
//                         title: Text(userType.title!),
//                       );
//                     },
//                   );
//                 }
//                 return const Center(child: Text('No user types available'));
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
