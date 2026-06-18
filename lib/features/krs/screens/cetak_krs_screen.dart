// lib/features/krs/screens/cetak_krs_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';

class CetakKrsScreen extends StatelessWidget {
  const CetakKrsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: AppStrings.cetakKrs),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                children: [
                  // Preview blue card
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.skyBlue,
                      borderRadius:
                          BorderRadius.circular(AppSizes.radiusMD),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Preview green card 1
                  _buildPreviewCard(),
                  const SizedBox(height: 16),
                  // Preview green card 2
                  _buildPreviewCard(),
                ],
              ),
            ),
          ),
          // Buttons
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            color: AppColors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  label: AppStrings.cetakKrs,
                  icon: AppIcons.print,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(AppStrings.krsBerhasilDicetak),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                CustomButton(
                  label: AppStrings.kirimViaEmail,
                  icon: AppIcons.email,
                  isOutlined: true,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(AppStrings.krsBerhasilDikirim),
                        backgroundColor: AppColors.greenLight,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard() {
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
        children: [
          Container(
            height: 10,
            decoration: const BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusMD),
                topRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
