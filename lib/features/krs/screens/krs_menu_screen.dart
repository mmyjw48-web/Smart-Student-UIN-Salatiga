// lib/features/krs/screens/krs_menu_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/widgets/custom_app_bar.dart';

class KrsMenuScreen extends StatelessWidget {
  const KrsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _KrsMenuItem(
        icon: AppIcons.kartuRencanaStudi,
        label: 'Kartu Rencana Studi',
        route: RouteNames.kartuRencanaStudi,
      ),
      _KrsMenuItem(
        icon: AppIcons.inputKrs,
        label: 'Input KRS',
        route: RouteNames.inputKrs,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: 'Sub Menu KRS'),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Container(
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
            mainAxisSize: MainAxisSize.min,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, item.route),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(
                          index == 0 ? AppSizes.radiusMD : 0),
                      topRight: Radius.circular(
                          index == 0 ? AppSizes.radiusMD : 0),
                      bottomLeft: Radius.circular(
                          index == items.length - 1 ? AppSizes.radiusMD : 0),
                      bottomRight: Radius.circular(
                          index == items.length - 1 ? AppSizes.radiusMD : 0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMD,
                        vertical: 16,
                      ),
                      child: Row(
                        children: [
                          Icon(item.icon,
                              color: AppColors.primary, size: 22),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              item.label,
                              style: const TextStyle(
                                fontSize: AppSizes.fontMD,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const Icon(AppIcons.chevronRight,
                              color: AppColors.textSecondary),
                        ],
                      ),
                    ),
                  ),
                  if (index < items.length - 1) const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _KrsMenuItem {
  final IconData icon;
  final String label;
  final String route;
  _KrsMenuItem({
    required this.icon,
    required this.label,
    required this.route,
  });
}
