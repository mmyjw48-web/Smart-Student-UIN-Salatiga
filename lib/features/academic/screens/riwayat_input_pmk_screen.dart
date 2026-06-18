// lib/features/academic/screens/riwayat_input_pmk_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_krs.dart';

class RiwayatInputPmkScreen extends StatefulWidget {
  const RiwayatInputPmkScreen({super.key});

  @override
  State<RiwayatInputPmkScreen> createState() => _RiwayatInputPmkScreenState();
}

class _RiwayatInputPmkScreenState extends State<RiwayatInputPmkScreen> {
  String _selectedSemester = 'Semester 4';
  bool _showDropdown = false;

  final List<String> _semesters = [
    'Semester 1', 'Semester 2', 'Semester 3', 'Semester 4'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: 'Riwayat Input PMK'),
      body: GestureDetector(
        onTap: () {
          if (_showDropdown) setState(() => _showDropdown = false);
        },
        child: Stack(
          children: [
            Column(
              children: [
                // Semester filter
                Container(
                  color: AppColors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingMD, vertical: 8),
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _showDropdown = !_showDropdown),
                    child: Row(
                      children: [
                        const Icon(AppIcons.filter,
                            color: AppColors.textPrimary, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _selectedSemester,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(AppIcons.chevronDown, size: 18),
                      ],
                    ),
                  ),
                ),
                // List
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Group header
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingMD,
                            vertical: 10,
                          ),
                          color: AppColors.greenLight,
                          child: Text(
                            'Paket $_selectedSemester',
                            style: const TextStyle(
                              color: AppColors.textWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        ...dummyKrs.map((krs) => _buildPmkItem(krs)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_showDropdown)
              Positioned(
                top: 0,
                left: 0,
                child: Material(
                  elevation: 4,
                  child: Container(
                    width: 200,
                    color: AppColors.white,
                    child: Column(
                      children: _semesters.map((s) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedSemester = s;
                              _showDropdown = false;
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Text(
                              s,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPmkItem(krs) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMD,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            krs.namaMk,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontMD,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                '${krs.jumlahSks} SKS',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppSizes.fontSM,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'KHS TA: 20252',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: AppSizes.fontSM,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius:
                      BorderRadius.circular(AppSizes.radiusRound),
                ),
                child: const Text(
                  '2026-02-09 08:01:08',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
