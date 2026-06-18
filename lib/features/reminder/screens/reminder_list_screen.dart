// lib/features/reminder/screens/reminder_list_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/services/reminder_service.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';

class ReminderListScreen extends StatefulWidget {
  const ReminderListScreen({super.key});

  @override
  State<ReminderListScreen> createState() => _ReminderListScreenState();
}

class _ReminderListScreenState extends State<ReminderListScreen> {
  final ReminderService _service = ReminderService();

  @override
  void initState() {
    super.initState();
    _service.addListener(_onUpdate);
  }

  void _onUpdate() => setState(() {});

  @override
  void dispose() {
    _service.removeListener(_onUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['Alarm', 'KRS', 'Bayar UKT'];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: AppStrings.reminder),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                children: categories
                    .map((cat) => _buildCategorySection(context, cat))
                    .toList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            child: CustomButton(
              label: AppStrings.createNewReminder,
              icon: AppIcons.add,
              onTap: () async {
                await Navigator.pushNamed(context, RouteNames.createReminder);
                setState(() {});
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 48,
        color: AppColors.white,
        child: const Center(
          child: Icon(Icons.menu, color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _buildCategorySection(BuildContext context, String category) {
    final reminders = _service.byCategory(category);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (category != 'Alarm') ...[
              const Icon(AppIcons.alarm, size: 22, color: AppColors.textPrimary),
              const SizedBox(width: 8),
            ],
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.softGray,
                borderRadius: BorderRadius.circular(AppSizes.radiusRound),
              ),
              child: Text(category,
                  style: const TextStyle(
                      fontSize: AppSizes.fontSM,
                      color: AppColors.textSecondary)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, RouteNames.reminderDay),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 90),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2))
              ],
            ),
            child: reminders.isEmpty
                ? Center(
                    child: Text(
                      'Tidak ada reminder $category',
                      style: const TextStyle(
                          color: AppColors.textHint,
                          fontSize: AppSizes.fontSM),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: reminders.take(3).map((r) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Icon(
                              r.isActive
                                  ? AppIcons.bellActive
                                  : AppIcons.bell,
                              size: 14,
                              color: r.isActive
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${r.day}  ${r.time}',
                              style: const TextStyle(
                                  fontSize: AppSizes.fontSM,
                                  color: AppColors.textPrimary),
                            ),
                            const Spacer(),
                            Text(
                              r.title,
                              style: const TextStyle(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.textSecondary),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
