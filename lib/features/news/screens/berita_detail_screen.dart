// lib/features/news/screens/berita_detail_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';

class BeritaDetailScreen extends StatelessWidget {
  const BeritaDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Detail Berita'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '[FEBI] Jadwal Ujian Komprehensif Periode April',
              style: TextStyle(
                fontSize: AppSizes.fontXXL,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '21 Mei 2026',
              style: TextStyle(
                fontSize: AppSizes.fontSM,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Mahasiswa yang yth, berikut adalah jadwal ujian komprehensif periode April 2026 untuk Fakultas Ekonomi dan Bisnis Islam UIN Salatiga.',
              style: TextStyle(
                fontSize: AppSizes.fontMD,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
