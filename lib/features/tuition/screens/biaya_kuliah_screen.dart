// lib/features/tuition/screens/biaya_kuliah_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/empty_state_widget.dart';

class BiayaKuliahScreen extends StatefulWidget {
  const BiayaKuliahScreen({super.key});

  @override
  State<BiayaKuliahScreen> createState() => _BiayaKuliahScreenState();
}

class _BiayaKuliahScreenState extends State<BiayaKuliahScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _historiData = [
    {
      'title': 'UKT/SPP Maba 2022 (Semester 1)',
      'via': 'BANKJATENGSYARIAH',
      'amount': 'Rp3.415.000,00',
      'date': '2024-07-02 12:03:02',
      'status': 'Telah Dibayarkan',
    },
    {
      'title': 'UKT/SPP (Semester 2)',
      'via': 'BRI',
      'amount': 'Rp3.415.000,00',
      'date': '2025-02-03 09:38:01',
      'status': 'Telah Dibayarkan',
    },
    {
      'title': 'UKT/SPP (Semester 3)',
      'via': 'BRI',
      'amount': 'Rp3.415.000,00',
      'date': '2025-07-28 10:43:01',
      'status': 'Telah Dibayarkan',
    },
    {
      'title': 'UKT/SPP (Semester 4)',
      'via': 'BRI',
      'amount': 'Rp3.415.000,00',
      'date': '2026-01-15 16:28:19',
      'status': 'Telah Dibayarkan',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(AppIcons.back, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          AppStrings.biayaKuliah,
          style: TextStyle(
              color: AppColors.textWhite, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.textWhite,
          indicatorWeight: 3,
          labelColor: AppColors.textWhite,
          unselectedLabelColor: AppColors.white.withOpacity(0.6),
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: AppStrings.tagihan),
            Tab(text: AppStrings.historiPembayaran),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tagihan tab
          _buildTagihanTab(),
          // Histori tab
          _buildHistoriTab(),
        ],
      ),
    );
  }

  Widget _buildTagihanTab() {
    return Column(
      children: [
        const Expanded(
          child: EmptyStateWidget(
            message: AppStrings.tidakAdaTagihan,
          ),
        ),
        // Bottom bar
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMD,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: const Border(
              top: BorderSide(color: AppColors.border),
            ),
          ),
          child: Row(
            children: [
              const Icon(AppIcons.creditCard,
                  color: AppColors.primary, size: 28),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppStrings.jumlahHarusDibayar,
                      style: TextStyle(
                        fontSize: AppSizes.fontSM,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Rp0,00',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: AppSizes.fontMD,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.softGray,
                  borderRadius:
                      BorderRadius.circular(AppSizes.radiusRound),
                ),
                child: const Text(
                  AppStrings.lanjutkan,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoriTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSizes.paddingMD),
      itemCount: 1,
      itemBuilder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusMD),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
              ),
            ],
          ),
          child: Column(
            children: _historiData.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingMD),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: AppSizes.fontMD,
                                    ),
                                  ),
                                  Text(
                                    'Melalui : ${item['via']}',
                                    style: const TextStyle(
                                      fontSize: AppSizes.fontSM,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.greenLight,
                                borderRadius: BorderRadius.circular(
                                    AppSizes.radiusRound),
                              ),
                              child: Text(
                                item['status'],
                                style: const TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: AppSizes.fontXS,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['amount'],
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: AppSizes.fontSM,
                              ),
                            ),
                            Text(
                              item['date'],
                              style: const TextStyle(
                                fontSize: AppSizes.fontSM,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (index < _historiData.length - 1)
                    const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
