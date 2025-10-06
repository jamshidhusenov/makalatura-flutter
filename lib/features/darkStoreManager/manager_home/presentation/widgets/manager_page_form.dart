import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:makalatura/core/theme/app_colors.dart';
import 'package:makalatura/features/account/presentation/pages/account_page.dart';
import 'package:makalatura/features/common_widgets/w_button.dart';
import 'package:makalatura/features/common_widgets/w_shimmer_loading.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/presentation/manager/manager_bloc.dart';
import 'package:makalatura/features/darkStoreManager/manager_home/presentation/widgets/manager_widget.dart';
import 'package:makalatura/features/picker_rs/home/presentation/pages/picker_home_page.dart';
import 'package:makalatura/features/receiving/receiving_home/presentation/pages/receiving_home_page.dart';
import 'package:makalatura/features/rs_receiving_allocation/presentation/pages/rs_allocation_home_page.dart';
import 'package:makalatura/features/sales/sales_home/presentation/pages/sales_page_form.dart';

class StoreManagerForm extends StatefulWidget {
  const StoreManagerForm({super.key});

  @override
  State<StoreManagerForm> createState() => _StoreManagerFormState();
}

class _StoreManagerFormState extends State<StoreManagerForm> {
  @override
  void initState() {
    context.read<ManagerBloc>().add(GetManagerData());
    super.initState();
  }

  Future<String> fetchAppVersion() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Рц - менеджер",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1D1B20),
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountPage()),
              );
            },
            icon: const Icon(Icons.menu, color: Color(0xFF1D1B20)),
          ),
        ],
      ),
      body: BlocBuilder<ManagerBloc, ManagerState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: state is ManagerDataSuccessState
                    ? RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: () async {
                          context.read<ManagerBloc>().add(GetManagerData());
                        },
                        child: ListView(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          children: [
                            AnimationButtonEffect(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const ReceivingHomePage(),
                                  ),
                                );
                              },
                              child: _buildCard(
                                title: 'Приемка',
                                iconPath: 'assets/icons/fileicon.png',
                                listAboutCards:
                                    state.storeManagerData.receiving?.listItems
                                        ?.map(
                                          (item) => AboutCards(
                                            title: item.title ?? '',
                                            count:
                                                item.count?.toString() ?? '0',
                                            color: 'g',
                                          ),
                                        )
                                        .toList() ??
                                    [],
                              ),
                            ),
                            const SizedBox(height: 12),
                            AnimationButtonEffect(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const RsAllocationHomePage(),
                                  ),
                                );
                              },
                              child: _buildSimpleCard(
                                title: "Распределение продукта РЦ",
                                icon: const Image(
                                  width: 24,
                                  height: 24,
                                  image: AssetImage(
                                    'assets/icons/inventoric.png',
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            AnimationButtonEffect(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const PickerHomePage(),
                                  ),
                                );
                              },
                              child: _buildCard(
                                title: 'Сборка',
                                iconPath: 'assets/icons/shop_icon.png',
                                listAboutCards:
                                    state.storeManagerData.assembly?.listItems
                                        ?.map(
                                          (item) => AboutCards(
                                            title: item.title ?? '',
                                            count:
                                                item.count?.toString() ?? '0',
                                            color: 'g',
                                          ),
                                        )
                                        .toList() ??
                                    [],
                              ),
                            ),
                            const SizedBox(height: 12),
                            AnimationButtonEffect(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SalesPageForm(),
                                  ),
                                );
                              },
                              child: _buildSimpleCard(
                                title: "Продажа РЦ",
                                icon: const Image(
                                  width: 24,
                                  height: 24,
                                  image: AssetImage(
                                    'assets/icons/inventoric.png',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : state is ManagerLoadingState
                    ? const WShimmerLoading()
                    : state is ManagerDataFailure
                    ? SizedBox(
                        height: MediaQuery.sizeOf(context).height - 128,
                        child: Center(
                          child: Text(state.failure.message.toString()),
                        ),
                      )
                    : const Center(child: Text("State not found")),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: FutureBuilder<String>(
                  future: fetchAppVersion(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return const Text("Error fetching version");
                    } else {
                      return Text(
                        "v${snapshot.data}",
                        style: const TextStyle(
                          color: Color(0xFF1D1B20),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSimpleCard({required String title, required Widget icon}) {
    return Container(
      height: 72,
      width: MediaQuery.of(context).size.width - 32,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: icon,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1D1B20),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String iconPath,
    required List<AboutCards> listAboutCards,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width - 32,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image(
                  width: 24,
                  height: 24,
                  image: AssetImage(iconPath),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1D1B20),
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          if (listAboutCards.isNotEmpty) const SizedBox(height: 16),
          if (listAboutCards.isNotEmpty)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: listAboutCards.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final card = listAboutCards[index];
                return Row(
                  children: [
                    Expanded(
                      child: Text(
                        card.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1D1B20),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getColorForStatus(card.color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        card.count,
                        style: TextStyle(
                          color: _getColorForStatus(card.color),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Color _getColorForStatus(String color) {
    switch (color) {
      case 'g':
        return Colors.green;
      case 'y':
        return const Color(0xffEEBA00);
      default:
        return Colors.redAccent;
    }
  }
}
