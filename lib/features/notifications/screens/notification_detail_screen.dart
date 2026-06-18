// lib/features/notifications/screens/notification_detail_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';

class NotificationDetailScreen extends StatelessWidget {
  const NotificationDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Detail Notifikasi'),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: const Center(
                child: Icon(
                  Icons.notifications_outlined,
                  color: AppColors.white,
                  size: 60,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Pembayaran Tagihan Berhasil',
              style: TextStyle(
                fontSize: AppSizes.fontXXL,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Senin, 28 Juli 2025 10:43 WIB',
              style: TextStyle(
                fontSize: AppSizes.fontSM,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Terima kasih telah melakukan pembayaran UKT Semester 4. Pembayaran Anda telah berhasil diproses. Semoga sukses dalam perkuliahan Anda.',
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
