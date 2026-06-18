// lib/features/academic/screens/edom_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_courses.dart';

class EdomScreen extends StatelessWidget {
  const EdomScreen({super.key});

  final List<Map<String, dynamic>> _semesters = const [
    {'sem': 4, 'label': 'Semester 4', 'status': 'Proses Pengisian', 'statusColor': 0xFFFF9800},
    {'sem': 3, 'label': 'Semester 3', 'status': 'Selesai', 'statusColor': 0xFF4CAF50},
    {'sem': 2, 'label': 'Semester 2', 'status': 'Selesai', 'statusColor': 0xFF4CAF50},
    {'sem': 1, 'label': 'Semester 1', 'status': 'Selesai', 'statusColor': 0xFF4CAF50},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: 'Semester Evaluasi'),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        itemCount: _semesters.length,
        itemBuilder: (context, index) {
          final item = _semesters[index];
          return _buildSemesterCard(context, item);
        },
      ),
    );
  }

  Widget _buildSemesterCard(BuildContext context, Map<String, dynamic> item) {
    final Color statusColor = Color(item['statusColor']);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusMD),
                topRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
            child: Stack(
              children: [
                // Decorative lines
                Positioned(
                  left: 20,
                  top: 20,
                  child: Container(
                    width: 120,
                    height: 4,
                    color: AppColors.green.withOpacity(0.6),
                  ),
                ),
                Positioned(
                  left: 20,
                  top: 32,
                  child: Container(
                    width: 80,
                    height: 3,
                    color: AppColors.green.withOpacity(0.4),
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 10,
                  child: Text(
                    item['label'],
                    style: const TextStyle(
                      fontSize: AppSizes.fontXXL,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius:
                        BorderRadius.circular(AppSizes.radiusRound),
                  ),
                  child: Text(
                    item['status'],
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: AppSizes.fontSM,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _showEdomDetail(context, item),
                  child: const Text(
                    'Isi / Detail Evaluasi',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.fontSM,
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

  void _showEdomDetail(BuildContext context, Map<String, dynamic> item) {
    final courses = dummyCourses
        .where((c) => c.semester == item['sem'])
        .toList();

    if (courses.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak ada mata kuliah')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _EdomDetailScreen(
          semester: item['label'],
          courses: courses,
        ),
      ),
    );
  }
}

class _EdomDetailScreen extends StatefulWidget {
  final String semester;
  final List courses;

  const _EdomDetailScreen({
    required this.semester,
    required this.courses,
  });

  @override
  State<_EdomDetailScreen> createState() => _EdomDetailScreenState();
}

class _EdomDetailScreenState extends State<_EdomDetailScreen> {
  int _currentCourseIndex = 0;
  int _currentQuestion = 0;
  int? _selectedAnswer;
  final int _totalQuestions = 24;

  final List<String> _categories = ['Pedagogik', 'Profesional', 'Kepribadian', 'Sosial'];
  int _selectedCategory = 0;

  final List<Map<String, dynamic>> _answers = [
    {'letter': 'A', 'text': 'Tidak Baik'},
    {'letter': 'B', 'text': 'Kurang'},
    {'letter': 'C', 'text': 'Cukup'},
    {'letter': 'D', 'text': 'Baik'},
    {'letter': 'E', 'text': 'Sangat Baik'},
  ];

  @override
  Widget build(BuildContext context) {
    final course = widget.courses[_currentCourseIndex];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(AppIcons.close),
                  ),
                ],
              ),
            ),
            // Avatar + name
            const CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.softGray,
              child: Icon(AppIcons.profile, size: 40, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            Text(
              course.dosen,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const Divider(),
            // Category tabs
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD),
              child: Row(
                children: _categories.asMap().entries.map((e) {
                  final isSelected = e.key == _selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = e.key),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary),
                        borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                        color: isSelected ? AppColors.primary : AppColors.white,
                      ),
                      child: Text(
                        e.value,
                        style: TextStyle(
                          color: isSelected ? AppColors.white : AppColors.primary,
                          fontSize: AppSizes.fontSM,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            // Question
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
              child: Text(
                '${_currentQuestion + 1}. Kesiapan dalam perkuliahan',
                style: const TextStyle(
                  fontSize: AppSizes.fontLG,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Answer options
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD),
                itemCount: _answers.length,
                itemBuilder: (context, index) {
                  final ans = _answers[index];
                  final isSelected = _selectedAnswer == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAnswer = index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingMD, vertical: 14),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSizes.radiusMD),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                                  BorderRadius.circular(AppSizes.radiusSM),
                            ),
                            child: Center(
                              child: Text(
                                ans['letter'],
                                style: const TextStyle(
                                  color: AppColors.textWhite,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(ans['text'],
                              style: const TextStyle(
                                  fontSize: AppSizes.fontMD)),
                          const Spacer(),
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Navigation
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_currentQuestion > 0) {
                        setState(() => _currentQuestion--);
                      }
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(AppIcons.back,
                          color: AppColors.textWhite),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius:
                          BorderRadius.circular(AppSizes.radiusSM),
                    ),
                    child: Text(
                      '${_currentQuestion + 1} / $_totalQuestions',
                      style: const TextStyle(color: AppColors.textWhite),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_currentQuestion < _totalQuestions - 1) {
                        setState(() {
                          _currentQuestion++;
                          _selectedAnswer = null;
                        });
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(AppIcons.chevronRight,
                          color: AppColors.textWhite),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
