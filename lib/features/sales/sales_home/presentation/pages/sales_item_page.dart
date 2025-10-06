import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:octo_image/octo_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:makalatura/core/constants/colors.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/core/utils/image_zoom_dialog_util.dart';
import 'package:makalatura/features/sales/sales_home/data/remote/models/sales_complete_model.dart';
import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_bloc.dart';
import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_event.dart';
import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_state.dart';
import 'package:makalatura/features/sales/sales_home/presentation/widgets/sale_item_product_widget.dart';

class SalesItemPage extends StatefulWidget {
  final int id;
  final String chequeNumber;

  const SalesItemPage({
    super.key,
    required this.id,
    required this.chequeNumber,
  });

  @override
  State<SalesItemPage> createState() => _SalesItemPageState();
}

class _SalesItemPageState extends State<SalesItemPage> {
  int productCount = 1;
  bool _showBarcodeInput = false;
  final TextEditingController _cellController = TextEditingController();
  final TextEditingController _productController = TextEditingController();
  TextEditingController idController = TextEditingController();
  Timer? _debounceTimer;
  final FocusNode _focusNode = FocusNode();

  String? barcode;
  String? uniqueCode;

  @override
  void initState() {
    super.initState();
    context.read<SalesBloc>().add(GetSaleByIdEvent(widget.id));
  }

  @override
  void dispose() {
    _cellController.dispose();
    _productController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(widget.chequeNumber, style: AppTextStyles.s16cTPfw500),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Opacity(
            opacity: 0,
            child: TextField(
              focusNode: _focusNode,
              autofocus: true,
              showCursor: false,
              enableSuggestions: false,
              autocorrect: false,
              keyboardType: TextInputType.none,
              onChanged: (value) async {
                _debounceTimer?.cancel();

                _debounceTimer = Timer(
                  const Duration(milliseconds: 200),
                  () async {
                    if (value.startsWith('26')) {
                      value = value.substring(0, 7);
                    }

                    idController.clear();
                    if (uniqueCode == null) {
                      uniqueCode = value;
                    } else if (barcode == null) {
                      barcode = value;

                      _showBarcodeInput = false;
                      context.read<SalesBloc>().add(
                        GetSaleProductEvent(uniqueCode!, barcode!),
                      );

                      uniqueCode = null;
                      barcode = null;

                      setState(() {});
                    } else {
                      showToast("Error");
                    }
                    setState(() {});
                    _focusNode.requestFocus();
                  },
                );
              },
              cursorColor: Colors.black,
              decoration: const InputDecoration(
                focusedBorder: InputBorder.none,
                border: InputBorder.none,
                hintText: "",
                hintStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xffA3A3A3),
                ),
              ),
              controller: idController,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Expanded(
                    child: BlocConsumer<SalesBloc, SalesState>(
                      listener: (context, state) {
                        if (state is CreateOrderItem) {
                          context.read<SalesBloc>().add(
                            GetSaleByIdEvent(widget.id),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is SalesLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is SingleSaleLoaded) {
                          return _buildSaleLoadedContent(state);
                        }

                        if (state is SaleProductState) {
                          return _buildProductContent(state);
                        }

                        if (state is CompleteSaleState) {
                          return _buildCompletedContent(state.sale);
                        }

                        if (state is SalesError) {
                          return _buildErrorContent(state);
                        }

                        return _buildEmptyContent();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_showBarcodeInput)
            Container(
              color: Colors.black.withOpacity(0.2),
              width: double.infinity,
              height: double.infinity,
              child: Center(child: _buildBarcodeInputs()),
            ),
        ],
      ),
    );
  }

  Widget _buildBarcodeInputs() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(uniqueCode ?? "Сканируйте ячейку"),
                const Icon(Icons.qr_code_scanner, color: AppColors.primary),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(barcode ?? "Сканируйте продукт"),
                const Icon(Icons.qr_code_scanner, color: AppColors.primary),
              ],
            ),
          ),
          // ElevatedButton(
          //   onPressed: () {
          //     setState(() {
          //       _showBarcodeInput = false;
          //     });
          //   },
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: const Color(0xFFF8B195),
          //     padding: const EdgeInsets.symmetric(vertical: 16),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(8),
          //     ),
          //   ),
          //   child: const Text(
          //     'Добавить продукт',
          //     style: TextStyle(
          //       fontSize: 16,
          //       fontWeight: FontWeight.w600,
          //       color: Colors.white,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildSaleLoadedContent(SingleSaleLoaded state) {
    if (state.sale.orderItems!.isNotEmpty) {
      return Stack(
        children: [
          ListView.separated(
            itemCount: state.sale.orderItems!.length,
            padding: const EdgeInsets.only(top: 16, bottom: 120),
            itemBuilder: (context, index) {
              final item = state.sale.orderItems![index];
              return SaleItemProductWidget(item: item);
            },
            separatorBuilder: (context, index) => const SizedBox(height: 16),
          ),

          Positioned(
            bottom: 5,
            left: 0,
            right: 0,
            child: state.sale.fiscalCheck != null
                ? _buildFiscalCheckButtons(state.sale.fiscalCheck!)
                : (state.sale.status != 'confirmed')
                ? _buildBottomButtons()
                : const SizedBox(),
          ),
        ],
      );
    }
    return Column(
      children: [
        const Spacer(),
        _buildEmptyContent(),
        const Spacer(),
        if (state.sale.status != 'confirmed') _buildBottomButtons(),
      ],
    );
  }

  Widget _buildProductContent(SaleProductState state) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 290.h,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xffA6B6C8).withValues(alpha: 0.24),
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff7090B0).withValues(alpha: 0.08),
                  offset: const Offset(0, 8),
                  blurRadius: 16,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ячейка: ${state.productModel.storageName}"),
                Text(
                  "Товар: ${state.productModel.product!.title}",
                  style: AppTextStyles.s14cTPfw500,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(
                  height: 200,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 180.h,
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => ImageZoomDialog(
                                      image: state.productModel.product!.image,
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: const Color(
                                      0xff697D95,
                                    ).withValues(alpha: 0.4),
                                  ),
                                  child: OctoImage(
                                    height: 210.h,
                                    image:
                                        state.productModel.product!.image !=
                                            null
                                        ? NetworkImage(
                                            state.productModel.product!.image!,
                                          )
                                        : const AssetImage(
                                            "assets/image/Error.png",
                                          ),
                                    placeholderBuilder:
                                        OctoPlaceholder.circularProgressIndicator(),
                                    errorBuilder: OctoError.icon(
                                      color: Colors.red,
                                    ),
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 10.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Количество :",
                                    style: AppTextStyles.s12cTPfw500,
                                  ),
                                  Text(
                                    state.productModel.availableQuantity
                                        .toString(),
                                    style: AppTextStyles.s12cTPfw500.copyWith(
                                      fontSize: 34,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        if (productCount > 1) {
                                          setState(() {
                                            productCount--;
                                          });
                                        }
                                      },
                                      icon: Icon(
                                        Icons.remove,
                                        color: productCount > 1
                                            ? Colors.black
                                            : Colors.grey[400],
                                        size: 30,
                                      ),
                                    ),
                                    Container(
                                      width: 40.w,
                                      alignment: Alignment.center,
                                      child: Text(
                                        productCount.toString(),
                                        style: AppTextStyles.s14cTPfw500
                                            .copyWith(
                                              fontSize: 30,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        if (productCount <
                                            (state
                                                    .productModel
                                                    .availableQuantity ??
                                                0)) {
                                          setState(() {
                                            productCount++;
                                          });
                                        }
                                      },
                                      icon: Icon(
                                        Icons.add,
                                        color:
                                            productCount <
                                                (state
                                                        .productModel
                                                        .availableQuantity ??
                                                    0)
                                            ? Colors.black
                                            : Colors.grey[400],
                                        size: 30,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.read<SalesBloc>().add(
                  CreateOrderItemEvent(
                    productId: state.productModel.id!,
                    storageItemId: state.productModel.product!.id!,
                    quantity: productCount,
                    orderId: widget.id,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Добавить продукт',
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
    );
  }

  Widget _buildErrorContent(SalesError state) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            state.message,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset("assets/icons/sale_empty_list.svg"),
        const SizedBox(height: 24),
        const Text(
          'Список пуст. Добавьте продукты',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildBottomButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                _showBarcodeInput = true;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Добавить продукт',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              context.read<SalesBloc>().add(CompleteSaleEvent(widget.id));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE2E2E2),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Завершить',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildFiscalCheckButtons(String fiscalCheck) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, -2),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                _viewFiscalCheck(fiscalCheck);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.visibility, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Просмотреть',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                _downloadFiscalCheck(fiscalCheck);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.file_download, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'Скачать',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _viewFiscalCheck(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);

        // Show a brief notification
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Чек открыт в браузере'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        // Show error if URL can't be launched
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Невозможно открыть чек'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка: $e'), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _downloadFiscalCheck(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);

        // Show a brief notification
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Чек открыт в браузере'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        // Show error if URL can't be launched
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Невозможно открыть чек'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка: $e'), backgroundColor: Colors.red),
      );
    }
  }

  Widget _buildCompletedContent(SalesCompleteModel sale) {
    return Container(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("${sale.checkNumber}", style: AppTextStyles.s16cTPfw500),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  sale.status ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoRow("Пользователь", "${sale.clientName}"),
          const SizedBox(height: 12),
          _buildInfoRow("Телефон", "${sale.clientPhone}"),
          const SizedBox(height: 12),
          _buildInfoRow("Тип пользователя", "${sale.userTypeName}"),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "К оплате:",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "${sale.totalPrice} сум",
                style: AppTextStyles.s14cTPfw500.copyWith(
                  color: Colors.green,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'На главную',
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
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        Text(value, style: AppTextStyles.s14cTPfw500),
      ],
    );
  }
}
