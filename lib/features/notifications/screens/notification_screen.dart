// lib/features/notifications/screens/notification_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/route_names.dart';
import '../../../data/dummy_data/dummy_notifications.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          AppStrings.notifikasi,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
            fontSize: AppSizes.fontXL,
          ),
        ),
      ),
      body: Column(
        children: [
          // Reminder bar
          _buildReminderBar(context),
          // Notification list
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: dummyNotifications.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notif = dummyNotifications[index];
                return _buildNotifItem(context, notif);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderBar(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteNames.reminderList),
      child: Container(
        color: AppColors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMD,
          vertical: 10,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                AppIcons.reminder,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                AppStrings.reminder,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontMD,
                ),
              ),
            ),
            const Icon(
              AppIcons.chevronRight,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotifItem(BuildContext context, notif) {
    final bool hasImage = notif.imageUrl != null;
    return InkWell(
      onTap: () => Navigator.pushNamed(context, RouteNames.notifikasiDetail),
      child: Container(
        color: AppColors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMD,
          vertical: 12,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left icon/image
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: hasImage
                    ? AppColors.softGray
                    : AppColors.primary,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
              ),
              child: Icon(
                AppIcons.bell,
                color: hasImage ? AppColors.textSecondary : AppColors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          notif.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: AppSizes.fontMD,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        AppIcons.bellActive,
                        color: AppColors.statusWarning,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        AppIcons.chevronRight,
                        color: AppColors.textSecondary,
                        size: 16,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    notif.body,
                    style: const TextStyle(
                      fontSize: AppSizes.fontSM,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (notif.date != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      notif.date!,
                      style: const TextStyle(
                        fontSize: AppSizes.fontXS,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
