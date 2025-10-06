import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:makalatura/core/extensions/widget_extensions.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/otk/data/models/cassa_category_model.dart';
import 'package:makalatura/features/otk/presentation/manager/otk_bloc.dart';

class CassaListPage extends StatefulWidget {
  const CassaListPage({super.key});

  @override
  State<CassaListPage> createState() => _CassaListPageState();
}

class _CassaListPageState extends State<CassaListPage> {
  @override
  void initState() {
    super.initState();
    context.read<OtkBloc>().add(const GetCassaListEvent());
  }

  String _formatDateTime(String dateTimeString) {
    try {
      final dateTime = DateTime.parse(dateTimeString);
      return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateTimeString;
    }
  }

  Color _getCashTypeColor(String cashType) {
    switch (cashType.toLowerCase()) {
      case 'income':
        return Colors.green;
      case 'expense':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getCashTypeIcon(String cashType) {
    switch (cashType.toLowerCase()) {
      case 'income':
        return Icons.trending_up;
      case 'expense':
        return Icons.trending_down;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Касса',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add, size: 24.w, color: Colors.white),
            onPressed: () {
              _showCreateCassaDialog(context);
            },
            tooltip: 'Добавить',
          ),

          IconButton(
            icon: Icon(Icons.refresh, size: 24.w, color: Colors.white),
            onPressed: () {
              context.read<OtkBloc>().add(const GetCassaListEvent());
            },
            tooltip: 'Обновить',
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
              leading: const Icon(
                Icons.account_balance_wallet,
                color: AppColors.primary,
              ),
              title: Text(
                'Касса',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
              selected: true,
              selectedTileColor: AppColors.primary.withOpacity(0.1),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.recycling, color: AppColors.primary),
              title: Text(
                'Список макулатуры',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                context.go('/home');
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
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement logout functionality
              },
            ),
          ],
        ),
      ),
      body: BlocBuilder<OtkBloc, OtkState>(
        builder: (context, state) {
          if (state is OtkLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is OtkCassaListSuccess) {
            if (state.cassaList.isEmpty) {
              return const Center(child: Text('Нет данных кассы'));
            }
            return SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: MediaQuery.of(context).size.width,
                    ),
                    child: DataTable(
                      columnSpacing: 24.w,
                      horizontalMargin: 16.w,
                      headingRowHeight: 56.h,
                      border: TableBorder.all(
                        color: Colors.black.withValues(alpha: 0.1),
                        width: 1.0,
                      ),
                      headingRowColor: MaterialStateProperty.all(
                        AppColors.primary.withOpacity(0.08),
                      ),
                      headingTextStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        color: AppColors.primary,
                        letterSpacing: 0.5,
                      ),
                      dataTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[800],
                      ),
                      columns: const [
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('№'),
                        ),
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('Тип'),
                        ),
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('Сумма'),
                        ),
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('Комментарий'),
                        ),
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('Категория'),
                        ),
                        DataColumn(
                          columnWidth: IntrinsicColumnWidth(),
                          label: Text('Дата'),
                        ),
                      ],
                      rows: state.cassaList.map((cassa) {
                        return DataRow(
                          cells: [
                            DataCell(
                              Text(
                                cassa.id.toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12.sp,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            DataCell(
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(6.w),
                                    decoration: BoxDecoration(
                                      color: _getCashTypeColor(
                                        cassa.cashType,
                                      ).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      _getCashTypeIcon(cassa.cashType),
                                      size: 16.w,
                                      color: _getCashTypeColor(cassa.cashType),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    cassa.cashType == 'income'
                                        ? 'Доход'
                                        : 'Расход',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13.sp,
                                      color: _getCashTypeColor(cassa.cashType),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DataCell(
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(6.w),
                                    decoration: BoxDecoration(
                                      color: Colors.blue[50],
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      Icons.attach_money,
                                      size: 16.w,
                                      color: Colors.blue[600],
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    cassa.amount.formattedAmount,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13.sp,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 200.w,
                                child: Text(
                                  cassa.comment,
                                  style: TextStyle(fontSize: 13.sp),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: cassa.category != null
                                      ? Colors.orange.withOpacity(0.1)
                                      : Colors.grey.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: cassa.category != null
                                        ? Colors.orange.withOpacity(0.3)
                                        : Colors.grey.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  cassa.category != null
                                      ? 'Категория ${cassa.category}'
                                      : 'Нет',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11.sp,
                                    color: cassa.category != null
                                        ? Colors.orange[700]
                                        : Colors.grey[600],
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(6.w),
                                    decoration: BoxDecoration(
                                      color: Colors.green[50],
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Icon(
                                      Icons.access_time,
                                      size: 16.w,
                                      color: Colors.green[600],
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: Text(
                                      _formatDateTime(cassa.createdAt),
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.grey[600],
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            );
          } else if (state is OtkFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64.w, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(
                    'Ошибка загрузки данных',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    state.error,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<OtkBloc>().add(const GetCassaListEvent());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Повторить'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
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

  void _showCreateCassaDialog(BuildContext context) {
    final amountController = TextEditingController();
    final commentController = TextEditingController();
    String selectedCashType = 'income';
    int? selectedCategoryId;
    List<CassaCategoryModel> categories = [];

    // Load categories first
    context.read<OtkBloc>().add(const GetCassaCategoryListEvent());

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return BlocListener<OtkBloc, OtkState>(
              listener: (context, state) {
                if (state is OtkCassaCategoryListSuccess) {
                  setState(() {
                    categories = state.categoryList;
                  });
                }
                if (state is OtkCassaCreateSuccess) {
                  Navigator.of(context).pop();
                  context.read<OtkBloc>().add(const GetCassaListEvent());
                }
              },
              child: AlertDialog(
                title: Text(
                  'Добавить запись в кассу',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Cash Type Dropdown
                      DropdownButtonFormField<String>(
                        value: selectedCashType,
                        decoration: InputDecoration(
                          labelText: 'Тип операции',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          prefixIcon: const Icon(Icons.swap_horiz),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'income',
                            child: Text('Доход'),
                          ),
                          DropdownMenuItem(
                            value: 'expense',
                            child: Text('Расход'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedCashType = value!;
                          });
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Amount
                      TextField(
                        controller: amountController,
                        decoration: InputDecoration(
                          labelText: 'Сумма',
                          hintText: 'например, 120000',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          prefixIcon: const Icon(Icons.attach_money),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 16.h),

                      // Category Dropdown
                      DropdownButtonFormField<int?>(
                        value: selectedCategoryId,
                        decoration: InputDecoration(
                          labelText: 'Категория',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          prefixIcon: const Icon(Icons.category),
                        ),
                        items: [
                          DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Без категории'),
                          ),
                          ...categories.map((category) {
                            return DropdownMenuItem<int?>(
                              value: category.id,
                              child: Text(category.title),
                            );
                          }),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedCategoryId = value;
                          });
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Comment
                      TextField(
                        controller: commentController,
                        decoration: InputDecoration(
                          labelText: 'Комментарий',
                          hintText: 'например, зан зорсан',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          prefixIcon: const Icon(Icons.comment),
                        ),
                        maxLines: 2,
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
                      final amountText = amountController.text.trim();
                      final comment = commentController.text.trim();

                      if (amountText.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Пожалуйста, введите сумму'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      final amount = int.tryParse(amountText);
                      if (amount == null || amount <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Пожалуйста, введите корректную сумму',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      // Dispatch create event
                      context.read<OtkBloc>().add(
                        CreateCassaEvent(
                          cashType: selectedCashType,
                          amount: amount,
                          category: selectedCategoryId,
                          comment: comment,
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
              ),
            );
          },
        );
      },
    );
  }
}
