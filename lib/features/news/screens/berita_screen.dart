// lib/features/news/screens/berita_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/empty_state_widget.dart';

class BeritaScreen extends StatefulWidget {
  const BeritaScreen({super.key});

  @override
  State<BeritaScreen> createState() => _BeritaScreenState();
}

class _BeritaScreenState extends State<BeritaScreen> {
  String _selectedFilter = 'Berita Fakultas';
  bool _showDropdown = false;

  final List<String> _filters = ['Berita Fakultas', 'Berita Rektorat'];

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
          AppStrings.berita,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
            fontSize: AppSizes.fontXL,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.search, color: AppColors.textWhite),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter row
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMD,
              vertical: 8,
            ),
            child: GestureDetector(
              onTap: () => setState(() => _showDropdown = !_showDropdown),
              child: Row(
                children: [
                  const Icon(AppIcons.filter, color: AppColors.textPrimary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _selectedFilter,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: AppSizes.fontMD,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(AppIcons.chevronDown, size: 20),
                ],
              ),
            ),
          ),
          // Dropdown
          if (_showDropdown)
            Container(
              color: AppColors.white,
              margin: const EdgeInsets.only(top: 0),
              child: Column(
                children: _filters.map((filter) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedFilter = filter;
                        _showDropdown = false;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMD,
                        vertical: 14,
                      ),
                      child: Text(
                        filter,
                        style: const TextStyle(
                          fontSize: AppSizes.fontMD,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          // Empty state
          const Expanded(
            child: EmptyStateWidget(message: 'Tidak ada berita tersedia saat ini'),
          ),
        ],
      ),
    );
  }
}
