// lib/features/account/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_student.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = dummyStudent;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: AppStrings.profilMahasiswa),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          children: [
            // Avatar + stats row
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              color: AppColors.scaffoldBg,
              child: Row(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 44,
                        backgroundColor: AppColors.softGray,
                        child: Icon(
                          AppIcons.profile,
                          size: 52,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.textPrimary,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.white, width: 2),
                          ),
                          child: const Icon(
                            AppIcons.camera,
                            size: 14,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatColumn(
                                student.semesterDitempuh.toString(),
                                'Semester'),
                            _buildStatColumn(
                                student.ipk.toString(), 'IPK'),
                            _buildStatColumn(
                                student.statusMahasiswa, 'Status'),
                          ],
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.softGray,
                              borderRadius: BorderRadius.circular(
                                  AppSizes.radiusSM),
                            ),
                            child: const Center(
                              child: Text(
                                AppStrings.editProfil,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppSizes.fontSM,
                                  color: AppColors.textPrimary,
                                ),
                              ),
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

            // Data Mahasiswa card
            _buildDataCard(
              title: AppStrings.dataMahasiswa,
              items: [
                _DataItem('Nama', student.name),
                _DataItem('NIM', student.nim),
                _DataItem('Program Studi', student.programStudi),
                _DataItem('Fakultas', student.fakultas),
                _DataItem('Status', student.statusMahasiswa),
                _DataItem(
                    'Semester', student.semesterDitempuh.toString()),
              ],
            ),

            const SizedBox(height: 12),

            // Data Orang Tua card
            _buildDataCard(
              title: AppStrings.dataOrangTua,
              items: [
                _DataItem('Nama Ayah', student.namaAyah),
                _DataItem('Nama Ibu', student.namaIbu),
              ],
            ),

            const SizedBox(height: 12),

            // Riwayat Pendidikan card
            _buildDataCard(
              title: 'Riwayat Pendidikan Terakhir',
              items: [
                _DataItem('Jenis', 'SMA / SMK / MA'),
                _DataItem('Nama Sekolah', 'SMA Negeri 1 Salatiga'),
                _DataItem('Tahun Lulus', '2022'),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: AppSizes.fontXL,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: AppSizes.fontSM,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDataCard({
    required String title,
    required List<_DataItem> items,
  }) {
    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusMD),
                topRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontWeight: FontWeight.bold,
                fontSize: AppSizes.fontMD,
              ),
            ),
          ),
          // Items
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...items.take(2).map((item) => _buildDataRow(item)),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {},
                  child: const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      AppStrings.tampilkanSemua,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: AppSizes.fontSM,
                      ),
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

  Widget _buildDataRow(_DataItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontSM,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.value,
            style: const TextStyle(
              fontSize: AppSizes.fontMD,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Divider(height: 1),
        ],
      ),
    );
  }
}

class _DataItem {
  final String label;
  final String value;
  _DataItem(this.label, this.value);
}
