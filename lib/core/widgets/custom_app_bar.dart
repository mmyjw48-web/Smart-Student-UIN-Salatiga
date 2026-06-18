// lib/core/widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_sizes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final List<Widget>? actions;
  final Color backgroundColor;
  final Color titleColor;
  final VoidCallback? onBack;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.actions,
    this.backgroundColor = AppColors.primary,
    this.titleColor = AppColors.textWhite,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      leading: showBack
          ? IconButton(
              icon: const Icon(AppIcons.back, color: AppColors.textWhite),
              onPressed: onBack ?? () => Navigator.pop(context),
            )
          : null,
      title: Text(
        title,
        style: TextStyle(
          color: titleColor,
          fontSize: AppSizes.fontXL,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.appBarHeight);
}

class CustomAppBarWithSearch extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onSearch;

  const CustomAppBarWithSearch({
    super.key,
    required this.title,
    this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textWhite,
          fontSize: AppSizes.fontXL,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(AppIcons.search, color: AppColors.textWhite),
          onPressed: onSearch,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.appBarHeight);
}
