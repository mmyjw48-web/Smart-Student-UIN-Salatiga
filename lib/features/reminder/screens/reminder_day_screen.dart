// lib/features/reminder/screens/reminder_day_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/services/reminder_service.dart';
import '../../../core/widgets/custom_app_bar.dart';

class ReminderDayScreen extends StatefulWidget {
  const ReminderDayScreen({super.key});

  @override
  State<ReminderDayScreen> createState() => _ReminderDayScreenState();
}

class _ReminderDayScreenState extends State<ReminderDayScreen> {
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

  String get _titleDate {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    const weekdays = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    final d = DateTime.now();
    return '${weekdays[d.weekday - 1]}, ${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final reminders = _service.reminders;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: CustomAppBar(title: _titleDate),
      body: Stack(
        children: [
          reminders.isEmpty
              ? const Center(
                  child: Text(
                    'Belum ada reminder',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(AppSizes.paddingMD),
                  itemCount: reminders.length,
                  itemBuilder: (context, index) {
                    final r = reminders[index];
                    return Dismissible(
                      key: Key(r.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: AppColors.statusDanger,
                        child: const Icon(Icons.delete_outline,
                            color: AppColors.white),
                      ),
                      onDismissed: (_) => _service.delete(r.id),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(AppSizes.paddingMD),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusMD),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 2))
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '${r.day}  ${r.time}',
                                  style: const TextStyle(
                                      fontSize: AppSizes.fontLG,
                                      color: AppColors.textPrimary),
                                ),
                                const Spacer(),
                                Switch(
                                  value: r.isActive,
                                  activeColor: AppColors.greenLight,
                                  onChanged: (_) => _service.toggleActive(r.id),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.softGray,
                                borderRadius:
                                    BorderRadius.circular(AppSizes.radiusSM),
                              ),
                              child: Text(r.title,
                                  style: const TextStyle(
                                      fontSize: AppSizes.fontSM,
                                      color: AppColors.textSecondary)),
                            ),
                            const SizedBox(height: 6),
                            if (r.notes.isNotEmpty)
                              Text(r.notes,
                                  style: const TextStyle(
                                      fontSize: AppSizes.fontXS,
                                      color: AppColors.textHint)),
                            const SizedBox(height: 4),
                            Container(
                              width: double.infinity,
                              height: 8,
                              decoration: BoxDecoration(
                                color: AppColors.softGray,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          // FAB
          Positioned(
            bottom: 24,
            right: 24,
            child: GestureDetector(
              onTap: () async {
                await Navigator.pushNamed(context, RouteNames.createReminder);
                setState(() {});
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.primary.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4))
                  ],
                ),
                child: const Icon(AppIcons.add,
                    color: AppColors.textWhite, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
