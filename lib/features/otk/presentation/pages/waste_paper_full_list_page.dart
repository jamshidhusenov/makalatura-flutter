// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:makalatura/core/extensions/widget_extensions.dart';
// import 'package:makalatura/core/theme/app_colors.dart';
// import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';
// import 'package:makalatura/features/otk/presentation/manager/otk_bloc.dart';

// class WastePaperFullListPage extends StatefulWidget {
//   const WastePaperFullListPage({super.key});

//   @override
//   State<WastePaperFullListPage> createState() => _WastePaperFullListPageState();
// }

// class _WastePaperFullListPageState extends State<WastePaperFullListPage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<OtkBloc>().add(const GetWastePaperFullListEvent());
//   }

//   String _formatDateTime(String dateTimeString) {
//     try {
//       final dateTime = DateTime.parse(dateTimeString);
//       return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
//     } catch (e) {
//       return dateTimeString;
//     }
//   }

//   Color _getPaymentTypeColor(String? paymentType) {
//     switch (paymentType?.toLowerCase()) {
//       case 'cash':
//         return Colors.green;
//       case 'card':
//         return Colors.blue;
//       default:
//         return Colors.grey;
//     }
//   }

//   IconData _getPaymentTypeIcon(String? paymentType) {
//     switch (paymentType?.toLowerCase()) {
//       case 'cash':
//         return Icons.money;
//       case 'card':
//         return Icons.credit_card;
//       default:
//         return Icons.help_outline;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Полный список макулатуры',
//           style: TextStyle(
//             fontSize: 20.sp,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh, size: 24.w, color: Colors.white),
//             onPressed: () {
//               context.read<OtkBloc>().add(const GetWastePaperFullListEvent());
//             },
//             tooltip: 'Обновить',
//           ),
//         ],
//       ),
//       drawer: Drawer(
//         width: 280.w,
//         elevation: 2.0,
//         child: Column(
//           children: [
//             DrawerHeader(
//               decoration: const BoxDecoration(color: AppColors.primary),
//               child: Center(
//                 child: Image(
//                   image: const AssetImage('assets/image/profpack_logo.png'),
//                   width: 180.w,
//                 ),
//               ),
//             ),
//             ListTile(
//               leading: const Icon(
//                 Icons.account_balance_wallet,
//                 color: AppColors.primary,
//               ),
//               title: Text(
//                 'Касса',
//                 style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 context.go('/cassa');
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.recycling, color: AppColors.primary),
//               title: Text(
//                 'Список макулатуры',
//                 style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 context.go('/home');
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.list_alt, color: AppColors.primary),
//               title: Text(
//                 'Полный список макулатуры',
//                 style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
//               ),
//               selected: true,
//               selectedTileColor: AppColors.primary.withOpacity(0.1),
//               onTap: () {
//                 Navigator.pop(context);
//               },
//             ),

//             const Spacer(),
//             ListTile(
//               leading: const Icon(Icons.logout, color: Colors.redAccent),
//               title: Text(
//                 'Выйти',
//                 style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 // Add logout logic here
//               },
//             ),
//           ],
//         ),
//       ),
//       body: BlocBuilder<OtkBloc, OtkState>(
//         builder: (context, state) {
//           if (state is OtkLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is OtkWastePaperFullListSuccess) {
//             return _buildDataTable(state.wastePaperFullList);
//           }
//            else if (state is OtkFailure) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.error_outline, size: 64, color: Colors.red),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Ошибка: ${state.error}',
//                     style: const TextStyle(fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       context.read<OtkBloc>().add(
//                         const GetWastePaperFullListEvent(),
//                       );
//                     },
//                     child: const Text('Повторить'),
//                   ),
//                 ],
//               ),
//             );
//           }
//           return const Center(child: Text('Данные недоступны'));
//         },
//       ),
//     );
//   }

//   Widget _buildDataTable(List<WastePaperFullModel> wastePaperList) {
//     return Container(
//       margin: EdgeInsets.all(16.w),
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(
//           minWidth: MediaQuery.of(context).size.width - 32.w,
//         ),
//         child: DataTable(
//           columnSpacing: 20.w,
//           headingRowColor: WidgetStateProperty.all(
//             AppColors.primary.withOpacity(0.1),
//           ),
//           headingTextStyle: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 14.sp,
//             color: AppColors.primary,
//           ),
//           columns: [
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('№'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Номер автомобиля'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Водитель'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Вес в'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Вес выхода'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Скидка %'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Цена/кг'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Общая цена'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Оплата'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Статус'),
//             ),
//             DataColumn(
//               columnWidth: IntrinsicColumnWidth(),
//               label: const Text('Дата'),
//             ),
//           ],
//           rows: wastePaperList.map((wastePaper) {
//             return DataRow(
//               cells: [
//                 DataCell(
//                   Text(
//                     wastePaper.id.toString(),
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 12.sp,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 8.w,
//                       vertical: 4.h,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.blue[50],
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                     child: Text(
//                       wastePaper.carNumber,
//                       style: TextStyle(
//                         fontWeight: FontWeight.w500,
//                         fontSize: 12.sp,
//                         color: Colors.blue[700],
//                       ),
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Text(
//                     wastePaper.driverName,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w500,
//                       fontSize: 13.sp,
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(4.w),
//                         decoration: BoxDecoration(
//                           color: Colors.green[50],
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         child: Icon(
//                           Icons.input,
//                           size: 14.w,
//                           color: Colors.green[600],
//                         ),
//                       ),
//                       SizedBox(width: 8.w),
//                       Text(
//                         '${wastePaper.weightIn} кг',
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 12.sp,
//                           color: Colors.green[700],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 DataCell(
//                   Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(4.w),
//                         decoration: BoxDecoration(
//                           color: Colors.orange[50],
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         child: Icon(
//                           Icons.output,
//                           size: 14.w,
//                           color: Colors.orange[600],
//                         ),
//                       ),
//                       SizedBox(width: 8.w),
//                       Text(
//                         '${wastePaper.weightOut} кг',
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 12.sp,
//                           color: Colors.orange[700],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 DataCell(
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 6.w,
//                       vertical: 2.h,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.red[50],
//                       borderRadius: BorderRadius.circular(4.r),
//                     ),
//                     child: Text(
//                       '${wastePaper.discountPercent}%',
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 11.sp,
//                         color: Colors.red[700],
//                       ),
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Text(
//                     wastePaper.pricePerKg.formattedAmount,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 12.sp,
//                       color: Colors.blue[700],
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(4.w),
//                         decoration: BoxDecoration(
//                           color: Colors.blue[50],
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         child: Icon(
//                           Icons.attach_money,
//                           size: 14.w,
//                           color: Colors.blue[600],
//                         ),
//                       ),
//                       SizedBox(width: 8.w),
//                       Text(
//                         wastePaper.totalPrice.formattedAmount,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 12.sp,
//                           color: Colors.blue[700],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 DataCell(
//                   wastePaper.paymentType != null
//                       ? Row(
//                           children: [
//                             Container(
//                               padding: EdgeInsets.all(4.w),
//                               decoration: BoxDecoration(
//                                 color: _getPaymentTypeColor(
//                                   wastePaper.paymentType,
//                                 ).withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(6.r),
//                               ),
//                               child: Icon(
//                                 _getPaymentTypeIcon(wastePaper.paymentType),
//                                 size: 14.w,
//                                 color: _getPaymentTypeColor(
//                                   wastePaper.paymentType,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(width: 8.w),
//                             Text(
//                               wastePaper.paymentType == 'cash'
//                                   ? 'Наличные'
//                                   : 'Карта',
//                               style: TextStyle(
//                                 fontWeight: FontWeight.w500,
//                                 fontSize: 12.sp,
//                                 color: _getPaymentTypeColor(
//                                   wastePaper.paymentType,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         )
//                       : Text(
//                           'N/A',
//                           style: TextStyle(
//                             fontSize: 12.sp,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                 ),
//                 DataCell(
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 8.w,
//                       vertical: 4.h,
//                     ),
//                     decoration: BoxDecoration(
//                       color: wastePaper.isPaid
//                           ? Colors.green[50]
//                           : Colors.red[50],
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           wastePaper.isPaid ? Icons.check_circle : Icons.cancel,
//                           size: 16.w,
//                           color: wastePaper.isPaid ? Colors.green : Colors.red,
//                         ),
//                         SizedBox(width: 4.w),
//                         Text(
//                           wastePaper.isPaid ? 'Оплачено' : 'Не оплачено',
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             fontSize: 11.sp,
//                             color: wastePaper.isPaid
//                                 ? Colors.green[700]
//                                 : Colors.red[700],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 DataCell(
//                   Text(
//                     _formatDateTime(wastePaper.createdAt),
//                     style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
//                   ),
//                 ),
//               ],
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }

// }
