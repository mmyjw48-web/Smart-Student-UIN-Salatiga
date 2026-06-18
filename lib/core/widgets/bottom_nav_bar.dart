// lib/core/widgets/bottom_nav_bar.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_strings.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int notifCount;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.notifCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.bottomNavInactive,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 10,
      ),
      unselectedLabelStyle: const TextStyle(fontSize: 10),
      items: [
        BottomNavigationBarItem(
          icon: Icon(currentIndex == 0 ? AppIcons.homeActive : AppIcons.home),
          label: AppStrings.home,
        ),
        BottomNavigationBarItem(
          icon: Icon(currentIndex == 1 ? AppIcons.news : AppIcons.news),
          label: AppStrings.berita,
        ),
        BottomNavigationBarItem(
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                currentIndex == 2
                    ? AppIcons.notificationActive
                    : AppIcons.notification,
              ),
              if (notifCount > 0)
                Positioned(
                  right: -6,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: AppColors.notifBadge,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      notifCount > 9 ? '9+' : notifCount.toString(),
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          label: AppStrings.notifikasi,
        ),
        BottomNavigationBarItem(
          icon: Icon(
            currentIndex == 3 ? AppIcons.accountActive : AppIcons.account,
          ),
          label: AppStrings.akun,
        ),
      ],
    );
  }
}
