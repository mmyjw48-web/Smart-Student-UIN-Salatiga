// lib/features/language/screens/language_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_languages.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final LanguageService _langService = LanguageService();
  late String _selectedCode;

  @override
  void initState() {
    super.initState();
    _selectedCode = _langService.languageCode;
  }

  void _selectLanguage(String code) {
    setState(() => _selectedCode = code);
    _langService.setLanguage(code);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          code == 'ar'
              ? 'تم تغيير اللغة إلى العربية'
              : code == 'en'
                  ? 'Language changed to English'
                  : 'Bahasa diubah ke Indonesia',
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedLang =
        dummyLanguages.firstWhere((l) => l.code == _selectedCode);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: const CustomAppBar(title: AppStrings.bahasa),
        body: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMD),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Currently selected
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMD,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        selectedLang.name,
                        style: const TextStyle(
                          fontSize: AppSizes.fontMD,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const Icon(AppIcons.check,
                        color: AppColors.textPrimary, size: 20),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                AppStrings.pilihBahasa,
                style: TextStyle(
                  fontSize: AppSizes.fontLG,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ...dummyLanguages.map((lang) {
                final isSelected = lang.code == _selectedCode;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () => _selectLanguage(lang.code),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMD,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: isSelected ? 1.5 : 1,
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSizes.radiusMD),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lang.name,
                                  style: TextStyle(
                                    fontSize: AppSizes.fontMD,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textSecondary,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                                if (lang.code == 'ar')
                                  const Text(
                                    'العربية',
                                    style: TextStyle(
                                      fontSize: AppSizes.fontSM,
                                      color: AppColors.textSecondary,
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(AppIcons.check,
                                color: AppColors.primary, size: 18),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
