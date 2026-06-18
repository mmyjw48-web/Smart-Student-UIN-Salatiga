// lib/features/academic/screens/kehadiran_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_courses.dart';

class KehadiranScreen extends StatelessWidget {
  const KehadiranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = dummyCourses.where((c) => c.semester == 4).toList();
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(AppIcons.back, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Daftar Hadir Makul',
          style: TextStyle(
              color: AppColors.textWhite, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.search, color: AppColors.textWhite),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          final pct = course.pertemuan > 0
              ? (course.hadir / course.pertemuan * 100).round()
              : 0;
          final isGreen = pct >= 75;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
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
            child: Stack(
              children: [
                // Decorative wave top-right
                Positioned(
                  top: 0,
                  right: 0,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(AppSizes.radiusMD),
                    ),
                    child: Container(
                      width: 80,
                      height: 60,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.accentLight],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingMD),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.statusOrange,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusRound),
                        ),
                        child: Text(
                          'Smt ${course.semester}',
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: AppSizes.fontXS,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        course.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: AppSizes.fontMD,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            'Pertemuan : ${course.pertemuan} x',
                            style: const TextStyle(
                              fontSize: AppSizes.fontSM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            'Hadir : ${course.hadir} x',
                            style: const TextStyle(
                              fontSize: AppSizes.fontSM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isGreen
                                  ? AppColors.greenLight
                                  : AppColors.statusOrange,
                              borderRadius: BorderRadius.circular(
                                  AppSizes.radiusRound),
                            ),
                            child: Text(
                              '$pct %',
                              style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: AppSizes.fontSM,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
