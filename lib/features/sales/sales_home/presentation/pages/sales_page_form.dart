import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/core/theme/app_text_styles.dart';
import 'package:makalatura/features/sales/sales_home/presentation/bloc/sales_event.dart';
import 'package:makalatura/features/sales/sales_home/presentation/pages/sales_item_page.dart';

import '../bloc/sales_bloc.dart';
import '../bloc/sales_state.dart';

class SalesPageForm extends StatefulWidget {
  const SalesPageForm({super.key});

  @override
  State<SalesPageForm> createState() => _SalesPageFormState();
}

class _SalesPageFormState extends State<SalesPageForm>
    with SingleTickerProviderStateMixin {
  int? userTypeId;
  int? clientId;
  late final SalesBloc _salesBloc;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  int _currentPage = 1;
  final String _searchQuery = '';

  late TabController _tabController;
  final List<String> _tabs = ['Черновик', 'Подтвержден'];
  final List<String?> _statuses = ['draft', 'confirmed'];

  @override
  void initState() {
    super.initState();
    _salesBloc = context.read<SalesBloc>();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabChange);

    // Initially load draft sales (first tab)
    _salesBloc.add(GetSalesEvent(status: _statuses[0]));
    _scrollController.addListener(_scrollListener);
  }

  void _handleTabChange() {
    if (!_tabController.indexIsChanging) {
      // Get the status for the selected tab
      final status = _statuses[_tabController.index];
      _salesBloc.add(GetSalesEvent(status: status));
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreClients();
    }
  }

  void _loadMoreClients() {
    if (!_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
      });
      _currentPage++;
      _salesBloc.add(
        GetClientsEvent(
          phone: _searchQuery.isEmpty ? null : _searchQuery,
          page: _currentPage,
        ),
      );
      setState(() {
        _isLoadingMore = false;
      });
    }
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
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3.0,
        ),
      ),
      body: BlocConsumer<SalesBloc, SalesState>(
        listener: (context, state) {
          if (state is SaleCreated) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SalesItemPage(
                  id: state.sale.id,
                  chequeNumber: state.sale.checkNumber,
                ),
              ),
            ).whenComplete(() {
              // Reload sales with current tab status
              final status = _statuses[_tabController.index];
              _salesBloc.add(GetSalesEvent(status: status));
            });
          }
        },
        builder: (context, state) {
          if (state is SalesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SalesLoaded) {
            return Stack(
              children: [
                _buildSalesList(state),
                if (_tabController.index == 0)
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: _buildUserTypeButton(context),
                  ),
              ],
            );
          } else if (state is SalesError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('No sales data'));
        },
      ),
    );
  }

  Widget _buildSalesList(SalesLoaded state) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.sales.length,
      itemBuilder: (context, index) {
        final sale = state.sales[index];
        return _SalesListItem(
          sale: sale,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    SalesItemPage(id: sale.id, chequeNumber: sale.checkNumber),
              ),
            ).whenComplete(() {
              // Reload sales with current tab status
              final status = _statuses[_tabController.index];
              _salesBloc.add(GetSalesEvent(status: status));
            });
          },
        );
      },
    );
  }

  Widget _buildUserTypeButton(BuildContext context) {
    return BlocBuilder<SalesBloc, SalesState>(
      buildWhen: (previous, current) =>
          current is UserTypeSelected || current is UserTypesLoaded,
      builder: (context, state) {
        String buttonText = 'Добавить новый заказ';
        if (state is UserTypeSelected) {
          buttonText = 'Выбран: ${state.selectedTitle}';
        }

        return ElevatedButton(
          onPressed: () async {
            if (!mounted) return;
            try {
              final result = await _showCombinedSelectionBottomSheet(context);
              if (mounted && result.$1 != null && result.$2 != null) {
                setState(() {
                  userTypeId = result.$1;
                  clientId = result.$2;
                });

                if (clientId != null && userTypeId != null) {
                  _salesBloc.add(CreateSaleEvent(clientId!, userTypeId!));
                } else {
                  _salesBloc.add(GetSalesEvent());
                }

                print(
                  'Selected User Type ID: $userTypeId, Selected Client ID: $clientId',
                );
              } else {
                _salesBloc.add(GetSalesEvent());
              }
            } catch (e) {
              _salesBloc.add(GetSalesEvent());
              print('Error in selection process: $e');
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(buttonText, style: AppTextStyles.s14cWfw500),
        );
      },
    );
  }

  Future<(int?, int?)> _showCombinedSelectionBottomSheet(
    BuildContext context,
  ) async {
    if (!context.mounted) return (null, null);

    int? selectedUserTypeId;
    int? selectedClientId;
    bool showClients = false;

    // Fetch user types
    _salesBloc.add(GetUserTypesEvent());

    final result = await showModalBottomSheet<(int?, int?)>(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Material(
        child: BlocProvider.value(
          value: _salesBloc,
          child: StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.85,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildBottomSheetHeader(showClients),
                          const SizedBox(height: 16),
                          _buildSearchField(showClients, (value) {
                            if (showClients) {
                              _salesBloc.add(GetClientsEvent(phone: value));
                            }
                          }),
                        ],
                      ),
                    ),
                    const Divider(height: 1, color: Colors.grey),
                    Expanded(
                      child: BlocConsumer<SalesBloc, SalesState>(
                        listener: (context, state) {
                          if (state is SalesError) {
                            Navigator.pop(context, (null, null));
                          }
                        },
                        builder: (context, state) {
                          if (state is SalesLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (!showClients && state is UserTypesLoaded) {
                            return _buildUserTypeSelection(
                              state.userTypes,
                              selectedUserTypeId,
                              (int id) =>
                                  setState(() => selectedUserTypeId = id),
                              () {
                                _salesBloc.add(GetClientsEvent());
                                setState(() {
                                  showClients = true;
                                });
                              },
                            );
                          }
                          if (showClients && state is ClientsLoaded) {
                            if (state.client.results == null ||
                                state.client.results!.isEmpty) {
                              return const Center(
                                child: Text('Клиенты не найдены'),
                              );
                            }
                            return _buildClientSelection(
                              state.client.results!,
                              selectedClientId,
                              (int id) => setState(() => selectedClientId = id),
                              () {
                                Navigator.pop(context, (
                                  selectedUserTypeId,
                                  selectedClientId,
                                ));
                              },
                              _isLoadingMore,
                              _scrollController,
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
    return result ?? (null, null);
  }

  // Helper widget: Bottom sheet header
  Widget _buildBottomSheetHeader(bool showClients) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          showClients ? 'Выберите пользователя' : 'Выберите тип пользователя',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context, (null, null)),
          child: const Icon(Icons.close),
        ),
      ],
    );
  }

  // Helper widget: Search field
  Widget _buildSearchField(bool showClients, ValueChanged<String> onChanged) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Искать',
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onChanged: onChanged,
      ),
    );
  }

  // Helper widget: User type selection
  Widget _buildUserTypeSelection(
    List userTypes,
    int? selectedUserTypeId,
    ValueChanged<int> onSelected,
    VoidCallback onContinue,
  ) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: userTypes.length,
            itemBuilder: (context, index) {
              final userType = userTypes[index];
              final isSelected = selectedUserTypeId == userType.id;
              return ListTile(
                title: Text(
                  userType.title ?? '',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? AppColors.primary : Colors.black,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => onSelected(userType.id),
              );
            },
            separatorBuilder: (context, index) =>
                const Divider(height: 1, color: Colors.grey),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: selectedUserTypeId == null ? null : onContinue,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Выбрать',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Helper widget: Client selection
  Widget _buildClientSelection(
    List clients,
    int? selectedClientId,
    ValueChanged<int> onSelected,
    VoidCallback onContinue,
    bool isLoadingMore,
    ScrollController controller,
  ) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            controller: controller,
            padding: EdgeInsets.zero,
            itemCount: clients.length + 1,
            itemBuilder: (context, index) {
              if (index == clients.length) {
                return isLoadingMore
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    : const SizedBox();
              }
              final client = clients[index];
              final isSelected = selectedClientId == client.id;
              return ListTile(
                title: Text(
                  client.fullName ?? 'No Name',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? AppColors.primary : Colors.black,
                  ),
                ),
                subtitle: Text(
                  client.phoneNumber ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? AppColors.primary : Colors.black,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => onSelected(client.id),
              );
            },
            separatorBuilder: (context, index) =>
                const Divider(height: 1, color: Colors.grey),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: selectedClientId == null ? null : onContinue,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Выбрать',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Extracted widget for a sales list item
class _SalesListItem extends StatelessWidget {
  final dynamic sale;
  final VoidCallback onTap;

  const _SalesListItem({super.key, required this.sale, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        onTap: onTap,
        title: Row(
          children: [
            Text(
              sale.checkNumber,
              style: const TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(width: 8),
            _buildItemCount(sale.client),
            const SizedBox(width: 8),
            if (sale.fiscalCheck != null)
              const Icon(Icons.qr_code_2_outlined, color: AppColors.textGreen),
          ],
        ),
        subtitle: _buildSaleDetails(),
      ),
    );
  }

  Widget _buildItemCount(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$count товаров',
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }

  Widget _buildFiscalCheckButtons(String fiscalCheck) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        fiscalCheck,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }

  Widget _buildSaleDetails() {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const Icon(Icons.access_time, size: 16, color: Colors.grey),
          const SizedBox(width: 4),
          Text(
            '${sale.createdAt.hour}:${sale.createdAt.minute}, ${sale.createdAt.day}.${sale.createdAt.month}.${sale.createdAt.year}',
            style: const TextStyle(color: Colors.grey),
          ),
          const Spacer(),
          _buildStatusTag("${sale.status}"),
        ],
      ),
    );
  }

  Widget _buildStatusTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }
}
