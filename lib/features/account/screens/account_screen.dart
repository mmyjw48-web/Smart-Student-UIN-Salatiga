// lib/features/account/screens/account_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/route_names.dart';
import '../../../data/dummy_data/dummy_student.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = dummyStudent;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0, 48, 0, 0),
              child: Column(
                children: [
                  const Text(
                    AppStrings.pengaturanAkun,
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: AppSizes.fontXL,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Profile card
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMD),
                    padding: const EdgeInsets.all(AppSizes.paddingMD),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.softGray,
                          child: Icon(
                            AppIcons.profile,
                            size: 40,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          student.name,
                          style: const TextStyle(
                            fontSize: AppSizes.fontLG,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusSM),
                          ),
                          child: Row(
                            children: [
                              _buildInfoCell('NIM', student.nim),
                              _buildInfoCell('Fakultas', student.fakultas),
                              _buildInfoCell('Program Studi', student.programStudi),
                              _buildInfoCell('Nama Perangkat', student.namaPerangkat),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Menu sections
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Akun section
                  const Text(
                    'Akun',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.fontLG,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMenuGroup(context, [
                    _MenuItem(AppIcons.profile, AppStrings.profilSaya,
                        RouteNames.profil),
                    _MenuItem(AppIcons.verifyEmail, AppStrings.verifikasiEmail,
                        null),
                    _MenuItem(AppIcons.eKtm, AppStrings.eKtm, RouteNames.eKtm),
                    _MenuItem(AppIcons.password, AppStrings.gantiPassword,
                        RouteNames.gantiPassword),
                    _MenuItem(AppIcons.logout, AppStrings.keluarAkun, null),
                  ]),
                  const SizedBox(height: 16),

                  // Lainnya section
                  const Text(
                    AppStrings.lainnya,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.fontLG,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildMenuGroup(context, [
                    _MenuItem(AppIcons.language, AppStrings.bahasa,
                        RouteNames.language),
                    _MenuItem(AppIcons.help, AppStrings.bantuan, RouteNames.help),
                    _MenuItem(AppIcons.terms, AppStrings.syaratKetentuan,
                        RouteNames.terms),
                    _MenuItem(AppIcons.rating, AppStrings.rating, null),
                    _MenuItem(AppIcons.aboutApp, AppStrings.tentangAplikasi,
                        RouteNames.aboutApp),
                  ]),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCell(String label, String value) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                color: AppColors.white.withOpacity(0.9),
                fontSize: 9,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuGroup(BuildContext context, List<_MenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              InkWell(
                onTap: () {
                  if (item.route != null) {
                    Navigator.pushNamed(context, item.route!);
                  }
                },
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(index == 0 ? AppSizes.radiusMD : 0),
                  topRight: Radius.circular(index == 0 ? AppSizes.radiusMD : 0),
                  bottomLeft: Radius.circular(
                      index == items.length - 1 ? AppSizes.radiusMD : 0),
                  bottomRight: Radius.circular(
                      index == items.length - 1 ? AppSizes.radiusMD : 0),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: AppColors.primary, size: 22),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: AppSizes.fontMD,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const Icon(
                        AppIcons.chevronRight,
                        color: AppColors.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              if (index < items.length - 1) const Divider(height: 1),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final String? route;

  _MenuItem(this.icon, this.label, this.route);
}
