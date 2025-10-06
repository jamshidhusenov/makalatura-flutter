import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:makalatura/core/extensions/widget_extensions.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/account/presentation/widgets/log_out_dialog.dart';
import 'package:makalatura/features/otk/presentation/manager/otk_bloc.dart';
import 'package:makalatura/features/otk/data/models/waste_paper_full_model.dart';

class OtkFormPage extends StatefulWidget {
  const OtkFormPage({super.key});

  @override
  State<OtkFormPage> createState() => _OtkFormPageState();
}

class _OtkFormPageState extends State<OtkFormPage> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;
  
  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  void _loadInitialData() {
    _currentPage = 1;
    context.read<OtkBloc>().add(const GetWastePaperFullListEvent());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      final currentState = context.read<OtkBloc>().state;
      if (currentState is OtkWastePaperFullListSuccess && 
          !currentState.isLoadingMore && 
          currentState.hasMoreData) {
        _loadMoreData();
      }
    }
  }

  void _loadMoreData() {
    _currentPage++;
    context.read<OtkBloc>().add(GetWastePaperFullListEvent(
      page: _currentPage,
    ));
  }

  String _formatDateTime(String dateTimeString) {
    try {
      final dateTime1 = DateTime.parse(dateTimeString);
      final dateTime = dateTime1.toLocal();
      return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateTimeString;
    }
  }

 

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        leading: Builder(
          builder: (context) => InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: const Row(
                children: [Icon(Icons.menu, color: Colors.white)],
              ),
            ),
          ),
        ),
        title: Image(
          image: const AssetImage('assets/image/profpack_logo.png'),
          width: 130.w,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              _showCreateWastePaperDialog(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              _loadInitialData();
            },
          ),
        ],
      ),
      drawer: Drawer(
        width: 280.w,
        elevation: 2.0,
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.primary),
              child: Center(
                child: Image(
                  image: const AssetImage('assets/image/profpack_logo.png'),
                  width: 180.w,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.recycling, color: AppColors.primary),
              title: Text(
                'Список макулатуры',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
              selected: true,
              selectedTileColor: AppColors.primary.withOpacity(0.1),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.account_balance_wallet,
                color: AppColors.primary,
              ),
              title: Text(
                'Касса',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                context.go('/cassa');
              },
            ),

            // ListTile(
            //   leading: const Icon(Icons.list_alt, color: AppColors.primary),
            //   title: Text(
            //     'Полный список макулатуры',
            //     style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
            //   ),
            //   onTap: () {
            //     Navigator.pop(context);
            //     context.go('/waste-paper-full');
            //   },
            // ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: Text(
                'Выйти',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.redAccent,
                ),
              ),
              onTap: () {
                logOutDialog(context);
              },
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
      body: BlocBuilder<OtkBloc, OtkState>(
        builder: (context, state) {
          if (state is OtkLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          //  else if (state is OtkWastePaperListSuccess) {
          //   if (state.wastePaperList.results.isEmpty) {
          //     return const Center(child: Text('Данные макулатуры не найдены'));
          //   }
          //   return Column(
          //     children: [
          //       // Green Add Button
          //       // Container(
          //       //   width: double.infinity,
          //       //   margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
          //       //   child: ElevatedButton(
          //       //     onPressed: () {
          //       //       _showCreateWastePaperDialog(context);
          //       //     },
          //       //     style: ElevatedButton.styleFrom(
          //       //       backgroundColor: const Color(
          //       //         0xFF34C759,
          //       //       ), // Green color from image
          //       //       foregroundColor: Colors.white,
          //       //       padding: EdgeInsets.symmetric(
          //       //         vertical: 12.h,
          //       //         horizontal: 24.w,
          //       //       ),
          //       //       shape: RoundedRectangleBorder(
          //       //         borderRadius: BorderRadius.circular(8.r),
          //       //       ),
          //       //       elevation: 2,
          //       //     ),
          //       //     child: Text(
          //       //       '+ Yozuv qo\'shish',
          //       //       style: TextStyle(
          //       //         fontSize: 16.sp,
          //       //         fontWeight: FontWeight.w600,
          //       //       ),
          //       //     ),
          //       //   ),
          //       // ),
          //       // Data Table
          //       Container(
          //         width: double.infinity,
          //         margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           borderRadius: BorderRadius.circular(12.r),
          //           boxShadow: [
          //             BoxShadow(
          //               color: Colors.black.withOpacity(0.1),
          //               blurRadius: 8.r,
          //               offset: Offset(0, 2.h),
          //             ),
          //           ],
          //         ),
          //         child: DataTable(
          //           columnSpacing: 24.w,
          //           horizontalMargin: 16.w,
          //           headingRowHeight: 56.h,
          //           dataRowHeight: 64.h,
          //           headingRowColor: WidgetStateProperty.all(
          //             const Color(0xFF2C3E50), // Dark blue color from image
          //           ),
          //           headingTextStyle: TextStyle(
          //             fontWeight: FontWeight.bold,
          //             fontSize: 14.sp,
          //             color: Colors.white,
          //             letterSpacing: 0.5,
          //           ),
          //           dataTextStyle: TextStyle(
          //             fontSize: 14.sp,
          //             color: Colors.grey[800],
          //           ),
          //           columns: const [
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Дата'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Машина №'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Откуда'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Тип'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Брутто'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Tapa'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Нетто'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Приход (Макулатура)'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Скидка %'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Цена'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Оплачено'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Долг'),
          //             ),
          //             DataColumn(
          //               columnWidth: IntrinsicColumnWidth(),
          //               label: Text('Действия'),
          //             ),
          //           ],
          //           rows: state.wastePaperList.results.map((wastePaper) {
          //             return DataRow(
          //               cells: [
          //                 // Дата
          //                 DataCell(
          //                   Text(
          //                     _formatDateTime2(wastePaper.createdAt),
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Машина №
          //                 DataCell(
          //                   Text(
          //                     wastePaper.carNumber,
          //                     style: TextStyle(
          //                       fontWeight: FontWeight.w500,
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Откуда
          //                 DataCell(
          //                   Text(
          //                     wastePaper.driverName,
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Тип
          //                 DataCell(
          //                   Text(
          //                     'Макулатура',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Брутто
          //                 DataCell(
          //                   Text(
          //                     '${wastePaper.weightIn} кг',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Tapa
          //                 DataCell(
          //                   Text(
          //                     '0 кг',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Нетто
          //                 DataCell(
          //                   Text(
          //                     '${wastePaper.weightIn} кг',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Приход (Макулатура)
          //                 DataCell(
          //                   Text(
          //                     '${wastePaper.weightIn} кг',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Скидка %
          //                 DataCell(
          //                   Text(
          //                     '0%',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Цена
          //                 DataCell(
          //                   Text(
          //                     '0 сум',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 // Оплачено
          //                 DataCell(
          //                   Text(
          //                     'Нет',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.red[700],
          //                       fontWeight: FontWeight.w500,
          //                     ),
          //                   ),
          //                 ),
          //                 // Долг
          //                 DataCell(
          //                   Text(
          //                     '0 сум',
          //                     style: TextStyle(
          //                       fontSize: 12.sp,
          //                       color: Colors.grey[800],
          //                     ),
          //                   ),
          //                 ),
          //                 //      DataCell(
          //                 //   wastePaper.status == 'wait'
          //                 //       ? IconButton(
          //                 //           onPressed: () {
          //                 //             _showUpdateWastePaperDialog(
          //                 //               context,
          //                 //               wastePaper,
          //                 //             );
          //                 //           },
          //                 //           icon: Icon(
          //                 //             Icons.save,
          //                 //             color: AppColors.primary.withOpacity(0.8),
          //                 //           ),
          //                 //           tooltip: 'Редактировать',
          //                 //         )
          //                 //       : const SizedBox(),
          //                 // ),
          //               ],
          //             );
          //           }).toList(),
          //         ),
          //       ),
          //     ],
          //   );
          // }
          
           else if (state is OtkWastePaperFullListSuccess) {
            return Column(
              children: [
                // Pagination info
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Загружено: ${state.wastePaperFullList.results.length} записей',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        'Страница: ${state.wastePaperFullList.page}/${state.wastePaperFullList.totalPages}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _buildDataTable(state.wastePaperFullList.results),
                ),
              ],
            );
          } else if (state is OtkFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 64.w, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(
                    'Error: ${state.error}',
                    style: TextStyle(fontSize: 16.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () {
                      _loadInitialData();
                    },
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('Неизвестное состояние'));
        },
      ),
    );
  }

  String _formatDateTime2(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  void _showCreateWastePaperDialog(BuildContext context) {
    final carNumberController = TextEditingController();
    final driverNameController = TextEditingController();
    final weightController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Создать запись макулатуры',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: carNumberController,
                  decoration: InputDecoration(
                    labelText: 'Машина номер',
                    hintText: 'например, A999AA',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    prefixIcon: const Icon(Icons.local_shipping),
                  ),
                ),
                SizedBox(height: 16.h),
                TextField(
                  controller: driverNameController,
                  decoration: InputDecoration(
                    labelText: 'Откуда',
                    hintText: 'например, Ташкент',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    prefixIcon: const Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 16.h),
                TextField(
                  controller: weightController,
                  decoration: InputDecoration(
                    labelText: 'Вес (кг)',
                    hintText: 'например, 3000',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    prefixIcon: const Icon(Icons.scale),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () {
                final carNumber = carNumberController.text.trim();
                final driverName = driverNameController.text.trim();
                final weightText = weightController.text.trim();

                if (carNumber.isEmpty ||
                    driverName.isEmpty ||
                    weightText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Пожалуйста, заполните все поля'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final weight = int.tryParse(weightText);
                if (weight == null || weight <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Пожалуйста, введите корректный вес'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                context.read<OtkBloc>().add(
                  CreateWastePaperEvent(
                    carNumber: carNumber,
                    driverName: driverName,
                    weightIn: weight,
                    onSuccess: () {
                      Navigator.of(context).pop();
                      _loadInitialData();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Создать'),
            ),
          ],
        );
      },
    );
  }

  void _showUpdateWastePaperDialog(BuildContext context, dynamic wastePaper) {
    final weightOutController = TextEditingController();
    final discountPercentController = TextEditingController();
    final pricePerKgController = TextEditingController();
    final commentController = TextEditingController();
    String selectedPaymentType = 'cash';
    bool isPaid = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                'Обновить запись',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Weight Out
                    TextField(
                      controller: weightOutController,
                      decoration: InputDecoration(
                        labelText: 'Вес выхода (кг)',
                        hintText: 'e.g., 100',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        prefixIcon: const Icon(Icons.scale),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16.h),

                    // Discount Percent
                    TextField(
                      controller: discountPercentController,
                      decoration: InputDecoration(
                        labelText: 'Процент скидки (%)',
                        hintText: 'e.g., 10',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        prefixIcon: const Icon(Icons.percent),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16.h),

                    // Price Per Kg
                    TextField(
                      controller: pricePerKgController,
                      decoration: InputDecoration(
                        labelText: 'Цена за кг',
                        hintText: 'e.g., 2000',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        prefixIcon: const Icon(Icons.attach_money),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16.h),

                    // Payment Type Dropdown
                    DropdownButtonFormField<String>(
                      value: selectedPaymentType,
                      decoration: InputDecoration(
                        labelText: 'Тип оплаты',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        prefixIcon: const Icon(Icons.payment),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'cash',
                          child: Text('Наличные'),
                        ),

                        DropdownMenuItem(
                          value: 'transfer',
                          child: Text('Перечисление'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedPaymentType = value!;
                        });
                      },
                    ),
                    SizedBox(height: 16.h),

                    // Comment
                    TextField(
                      controller: commentController,
                      decoration: InputDecoration(
                        labelText: 'Комментарий',
                        hintText: 'e.g., Salom',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        prefixIcon: const Icon(Icons.comment),
                      ),
                      maxLines: 2,
                    ),
                    SizedBox(height: 16.h),

                    // Is Paid Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: isPaid,
                          onChanged: (value) {
                            setState(() {
                              isPaid = value!;
                            });
                          },
                        ),
                        const Text('Оплачено'),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Отмена'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final weightOutText = weightOutController.text.trim();
                    final discountPercentText = discountPercentController.text
                        .trim();
                    final pricePerKgText = pricePerKgController.text.trim();
                    final comment = commentController.text.trim();

                    if (weightOutText.isEmpty ||
                        discountPercentText.isEmpty ||
                        pricePerKgText.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Пожалуйста, заполните все обязательные поля',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    final weightOut = int.tryParse(weightOutText);
                    final discountPercent = int.tryParse(discountPercentText);
                    final pricePerKg = int.tryParse(pricePerKgText);

                    if (weightOut == null || weightOut <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Пожалуйста, введите корректный вес выхода',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    if (discountPercent == null ||
                        discountPercent < 0 ||
                        discountPercent > 100) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Процент скидки должен быть от 0 до 100',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    if (pricePerKg == null || pricePerKg <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Пожалуйста, введите корректную цену за кг',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    // Dispatch update event
                    context.read<OtkBloc>().add(
                      UpdateWastePaperEvent(
                        id: wastePaper.id,
                        weightOut: weightOut,
                        discountPercent: discountPercent,
                        pricePerKg: pricePerKg,
                        paymentType: selectedPaymentType,
                        comment: comment,
                        isPaid: isPaid,
                        onSuccess: () {
                          Navigator.of(context).pop();
                          // Refresh the list
                          _loadInitialData();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Обновить'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, dynamic wastePaper) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Удалить запись макулатуры',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Вы уверены, что хотите удалить запись макулатуры для автомобиля ${wastePaper.carNumber}?',
            style: TextStyle(fontSize: 16.sp),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement delete functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Функция удаления будет реализована'),
                    backgroundColor: Colors.orange,
                  ),
                );
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Удалить'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDataTable(List<WastePaperFullModel> wastePaperList) {
    return BlocBuilder<OtkBloc, OtkState>(
      builder: (context, state) {
        final isLoadingMore = state is OtkWastePaperFullListSuccess && state.isLoadingMore;
        final hasMoreData = state is OtkWastePaperFullListSuccess && state.hasMoreData;
        
        return SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
          // Green Add Button
          // Container(
          //   width: double.infinity,
          //   margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
          //   child: ElevatedButton(
          //     onPressed: () {
          //       _showCreateWastePaperDialog(context);
          //     },
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: const Color(
          //         0xFF34C759,
          //       ), // Green color from image
          //       foregroundColor: Colors.white,
          //       padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 24.w),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(8.r),
          //       ),
          //       elevation: 2,
          //     ),
          //     child: Text(
          //       '+ Yozuv qo\'shish',
          //       style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          //     ),
          //   ),
          // ),
          // Data Table
          Container(
            margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: MediaQuery.of(context).size.width - 32.w,
                ),
                child: DataTable(
                  columnSpacing: 20.w,
                  border: TableBorder.all(
                    color: Colors.black.withValues(alpha: 0.1),
                    width: 1.0,
                  ),
                  headingRowColor: WidgetStateProperty.all(
                    AppColors.primary, // Dark blue color from image
                  ),
                  headingTextStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                  columns: const [
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Дата'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Машина №'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Откуда'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Тип'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Брутто'),
                    ),
                    // DataColumn(
                    //   columnWidth: IntrinsicColumnWidth(),
                    //   label: Text('Tapa'),
                    // ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Нетто'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Приход (Макулатура)'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Скидка %'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Цена'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Оплачено'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Долг'),
                    ),
                    DataColumn(
                      columnWidth: IntrinsicColumnWidth(),
                      label: Text('Действия'),
                    ),
                  ],
                  rows: wastePaperList.map((wastePaper) {
                    return DataRow(
                      cells: [
                        // Дата
                        DataCell(
                          Text(
                            _formatDateTime(wastePaper.createdAt),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Машина №
                        DataCell(
                          Text(
                            wastePaper.carNumber,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Откуда
                        DataCell(
                          Text(
                            wastePaper.driverName,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Тип
                        DataCell(
                          Text(
                            'Макулатура',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Брутто
                        DataCell(
                          Text(
                            '${wastePaper.weightIn} кг',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Tapa
                        // DataCell(
                        //   Text(
                        //     '0 кг',
                        //     style: TextStyle(
                        //       fontSize: 12.sp,
                        //       color: Colors.grey[800],
                        //     ),
                        //   ),
                        // ),
                        // Нетто
                        DataCell(
                          Text(
                            '${wastePaper.weightOut} кг',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Приход (Макулатура)
                        DataCell(
                          Text(
                            '${wastePaper.wastePaperWeight} кг',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Скидка %
                        DataCell(
                          Text(
                            '${wastePaper.discountPercent}%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Цена
                        DataCell(
                          Text(
                            wastePaper.totalPrice.formattedAmount,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        // Оплачено
                        DataCell(
                          Text(
                            wastePaper.isPaid ? 'Да' : 'Нет',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: wastePaper.isPaid
                                  ? Colors.green[700]
                                  : Colors.red[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        // Долг
                        DataCell(
                          Text(
                            wastePaper.isPaid
                                ? '0 сум'
                                : wastePaper.totalPrice.formattedAmount,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: wastePaper.isPaid
                                  ? Colors.green[700]
                                  : Colors.red[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        // Действия
                        DataCell(
                          wastePaper.status == 'wait'
                              ? IconButton(
                                  onPressed: () {
                                    _showUpdateWastePaperDialog(
                                      context,
                                      wastePaper,
                                    );
                                  },
                                  icon: Icon(
                                    Icons.save,
                                    color: AppColors.primary.withOpacity(0.8),
                                  ),
                                  tooltip: 'Редактировать',
                                )
                              : const SizedBox(),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          
          // Loading more indicator
          if (isLoadingMore)
            Container(
              padding: EdgeInsets.all(16.h),
              child: const CircularProgressIndicator(),
            ),
          
          // End of data indicator
          if (!hasMoreData && wastePaperList.isNotEmpty)
            Container(
              padding: EdgeInsets.all(16.h),
              child: Text(
                'Все данные загружены',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
      },
    );
  }
}
