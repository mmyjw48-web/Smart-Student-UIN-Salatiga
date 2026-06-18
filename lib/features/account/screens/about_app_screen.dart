// lib/features/account/screens/about_app_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: AppStrings.tentangAplikasi),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logos row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // DSA Technology logo placeholder
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.softGray,
                    borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.layers_outlined,
                          color: AppColors.primary, size: 36),
                      const Text(
                        'DSA Technology',
                        style: TextStyle(
                          fontSize: 8,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // App logo placeholder
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  ),
                  child: const Center(
                    child: Text(
                      'SMART\nSTUDENT\nUIN SALATIGA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              AppStrings.appName,
              style: TextStyle(
                fontSize: AppSizes.fontTitle,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Versi 2.3',
              style: TextStyle(
                  fontSize: AppSizes.fontMD, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            const Text(
              'Device ID : ******e3c3b70e61',
              style: TextStyle(
                  fontSize: AppSizes.fontMD, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            const Text(
              'Copyright © TIPD UIN Salatiga 2026',
              style: TextStyle(
                  fontSize: AppSizes.fontMD, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'https://uinsalatiga.ac.id',
                style: TextStyle(
                  color: AppColors.greenLight,
                  fontSize: AppSizes.fontMD,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              '    Smart Student adalah aplikasi akademik mahasiswa yang dikembangkan oleh DSA Technology. Aplikasi ini dikembangkan untuk mahasiswa UIN Salatiga yang dapat digunakan untuk menunjang kegiatan akademik mahasiswa. Konsep dari aplikasi ini adalah mengintegrasikan layanan dari berbagai layanan yang sudah ada. Sampai saat ini aplikasi masih dalam tahap pengembangan atau versi beta, kamu mungkin akan menemukan beberapa error saat menggunakan aplikasi ini.',
              style: TextStyle(
                fontSize: AppSizes.fontMD,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '    Kedepannya aplikasi ini akan terus dikembangkan dan akan banyak layanan yang diintegrasikan, Masukan dari user sangat kami butuhkan untuk mengembangkan aplikasi ini. Kamu dapat memberikan masukan kepada developer kami dengan mengklik tombol dibawah.',
              style: TextStyle(
                fontSize: AppSizes.fontMD,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              label: 'Bantu kami untuk berkembang',
              icon: AppIcons.whatsapp,
              onTap: () {},
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
