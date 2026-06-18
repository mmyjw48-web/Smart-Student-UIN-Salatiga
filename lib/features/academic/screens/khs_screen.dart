// lib/features/academic/screens/khs_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_courses.dart';
import '../../../data/models/course_model.dart';

class KhsScreen extends StatefulWidget {
  const KhsScreen({super.key});

  @override
  State<KhsScreen> createState() => _KhsScreenState();
}

class _KhsScreenState extends State<KhsScreen> {
  String _selectedSemester = 'Semester 1';
  bool _showDropdown = false;

  final List<String> _semesters = [
    'Semester 1',
    'Semester 2',
    'Semester 3',
    'Semester 4'
  ];

  List<CourseModel> get _filteredCourses {
    final semNum =
        int.tryParse(_selectedSemester.replaceAll('Semester ', '')) ?? 1;
    return dummyCourses.where((c) => c.semester == semNum).toList();
  }

  double get _ipSemester {
    final courses = _filteredCourses;
    if (courses.isEmpty) return 0;
    double totalBobot = 0;
    int totalSks = 0;
    for (final c in courses) {
      totalBobot += c.bobotNilai * c.sks;
      totalSks += c.sks;
    }
    if (totalSks == 0) return 0;
    return totalBobot / totalSks;
  }

  int get _sksSemester {
    return _filteredCourses.fold<int>(0, (sum, c) => sum + c.sks);
  }

  @override
  Widget build(BuildContext context) {
    final semNum =
        int.tryParse(_selectedSemester.replaceAll('Semester ', '')) ?? 1;
    final courses = _filteredCourses;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(AppIcons.back, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'KHS',
          style: TextStyle(
              color: AppColors.textWhite, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.download, color: AppColors.textWhite),
            onPressed: () {},
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          if (_showDropdown) setState(() => _showDropdown = false);
        },
        child: Stack(
          children: [
            Column(
              children: [
                // Semester filter bar - styled like screenshots
                Container(
                  color: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingMD, vertical: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _showDropdown = !_showDropdown),
                    child: Row(
                      children: [
                        const Icon(AppIcons.filter,
                            color: AppColors.textWhite, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _selectedSemester,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(AppIcons.chevronDown,
                            color: AppColors.textWhite, size: 18),
                      ],
                    ),
                  ),
                ),
                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSizes.paddingMD),
                    child: Column(
                      children: [
                        // Semester summary card
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusMD),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding:
                                      const EdgeInsets.all(AppSizes.paddingMD),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      right:
                                          BorderSide(color: AppColors.border),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Semester',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text('$semNum'),
                                      const Divider(),
                                      const Text(
                                        'SKS Semester',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(courses.isEmpty
                                          ? '-'
                                          : '$_sksSemester'),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(AppSizes.paddingMD),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'IP Semester',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      if (courses.isEmpty)
                                        Container(
                                          width: 32,
                                          height: 8,
                                          color: AppColors.statusDanger,
                                        )
                                      else
                                        Text(
                                          _ipSemester.toStringAsFixed(2),
                                          style: const TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.statusOrange,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Course cards
                        if (courses.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(AppSizes.paddingXL),
                            child: const Text(
                              'Silahkan isi evaluasi dosen semester dahulu untuk melihat KHS',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        else
                          ...courses.map((c) => _buildCourseCard(c)),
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

  Widget _buildCourseCard(course) {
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                  ),
                  child: Text(
                    '${course.sks} SKS',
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
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(AppIcons.chart,
                        size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      'Bobot Nilai : ${course.bobotNilai}',
                      style: const TextStyle(
                        fontSize: AppSizes.fontSM,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(AppIcons.kelas,
                        size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      'Kelas : ${course.kelas}',
                      style: const TextStyle(
                        fontSize: AppSizes.fontSM,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: AppColors.greenLight,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          course.grade,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.bold,
                            fontSize: AppSizes.fontSM,
                          ),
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
  }
}
