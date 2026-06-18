// lib/features/krs/screens/input_krs_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/empty_state_widget.dart';

class InputKrsScreen extends StatelessWidget {
  const InputKrsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: 'Input KRS'),
      body: Column(
        children: [
          const Expanded(
            child: EmptyStateWidget(
              message:
                  'Periode input KRS sudah selesai, batas akhir input KRS pada 18 Februari 2026 07:00:00',
            ),
          ),
          // Bottom bar
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border(
                top: BorderSide(
                    color: AppColors.greenLight, width: 3),
              ),
            ),
            child: Row(
              children: [
                const Icon(AppIcons.jumlahSks,
                    color: AppColors.textPrimary, size: 28),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jumlah krs mata kuliah',
                        style: TextStyle(
                          fontSize: AppSizes.fontSM,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '0 Mata Kuliah (0 SKS)',
                        style: TextStyle(
                          fontSize: AppSizes.fontMD,
                          fontWeight: FontWeight.bold,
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
                    'Simpan',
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
      ),
    );
  }
}
