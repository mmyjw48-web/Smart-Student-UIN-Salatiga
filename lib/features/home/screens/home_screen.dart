// lib/features/home/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/route_names.dart';
import '../../../core/widgets/menu_item_card.dart';
import '../../../core/widgets/section_title.dart';
import '../../../data/dummy_data/dummy_student.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showAllMenu = false;

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': AppIcons.jadwal, 'label': AppStrings.jadwal, 'route': RouteNames.jadwal},
    {'icon': AppIcons.presensi, 'label': AppStrings.presensi, 'route': RouteNames.presensi},
    {'icon': AppIcons.kehadiran, 'label': AppStrings.kehadiran, 'route': RouteNames.kehadiran},
    {'icon': AppIcons.penawaranMk, 'label': AppStrings.penawaranMk, 'route': RouteNames.penawaranMk},
    {'icon': AppIcons.krs, 'label': AppStrings.krs, 'route': RouteNames.krsMenu},
    {'icon': AppIcons.khs, 'label': AppStrings.khs, 'route': RouteNames.khs},
    {'icon': AppIcons.biayaKuliah, 'label': AppStrings.biayaKuliah, 'route': RouteNames.biayaKuliah},
    {'icon': AppIcons.edom, 'label': AppStrings.edom, 'route': RouteNames.edom},
    {'icon': AppIcons.riwayatIp, 'label': AppStrings.riwayatIp, 'route': RouteNames.riwayatIp},
  ];

  @override
  Widget build(BuildContext context) {
    final student = dummyStudent;
    final displayedMenu = _showAllMenu ? _menuItems : _menuItems.take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: CustomScrollView(
        slivers: [
          // Header Banner
          SliverToBoxAdapter(
            child: _buildHeader(context, student),
          ),

          // Academic Check Banner
          SliverToBoxAdapter(
            child: _buildAcademicCheckBanner(context),
          ),

          // Menu Card
          SliverToBoxAdapter(
            child: _buildMenuCard(context, displayedMenu),
          ),

          // Pengumuman
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.paddingMD,
                AppSizes.paddingMD,
                AppSizes.paddingMD,
                AppSizes.paddingSM,
              ),
              child: SectionTitle(
                title: AppStrings.pengumuman,
                actionLabel: AppStrings.lihatLebih,
                onAction: () {},
              ),
            ),
          ),

          // Announcement cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.paddingMD, 0, AppSizes.paddingMD, AppSizes.paddingMD,
            ),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildAnnouncementCard(context, index),
                childCount: 4,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, student) {
    return Container(
      height: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight, AppColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Background geometric shapes
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: logo + profile icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'UIN Salatiga',
                            style: TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.statusOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          AppIcons.profile,
                          color: AppColors.textWhite,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Student card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: const BoxDecoration(
                              color: AppColors.softGray,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              AppIcons.profile,
                              size: 28,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  AppStrings.selamatPagi,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  student.name,
                                  style: const TextStyle(
                                    fontSize: AppSizes.fontLG,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Green',
                                style: TextStyle(
                                  color: AppColors.greenLight,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Wasathiyah',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 9,
                                ),
                              ),
                              const Text(
                                'Campus',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusSM),
                        ),
                        child: Row(
                          children: [
                            _buildStatItem(
                              AppStrings.jumlahIpKumulatif,
                              student.ipk.toString(),
                              false,
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.white.withOpacity(0.3),
                            ),
                            _buildStatItem(
                              AppStrings.statusMahasiswa,
                              student.statusMahasiswa,
                              true,
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.white.withOpacity(0.3),
                            ),
                            _buildStatItem(
                              AppStrings.jumlahSks,
                              student.jumlahSks.toString(),
                              false,
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.white.withOpacity(0.3),
                            ),
                            _buildStatItem(
                              AppStrings.semesterDitempuh,
                              student.semesterDitempuh.toString(),
                              false,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, bool isGreen) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: AppColors.white.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                fontSize: AppSizes.fontMD,
                fontWeight: FontWeight.bold,
                color: isGreen ? AppColors.greenLight : AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAcademicCheckBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSizes.paddingMD),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMD, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              AppIcons.bell,
              color: AppColors.textWhite,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Ada Mata Kuliah, Periksa dan input Penawaran',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: AppSizes.fontSM,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () =>
                Navigator.pushNamed(context, RouteNames.penawaranMk),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.statusOrange,
                borderRadius: BorderRadius.circular(AppSizes.radiusRound),
              ),
              child: const Text(
                '• Periksa',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppSizes.fontSM,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, List<Map<String, dynamic>> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
      padding: const EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppStrings.menu,
            style: TextStyle(
              fontSize: AppSizes.fontLG,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 8,
            childAspectRatio: 0.9,
            children: items.map((item) {
              return MenuItemCard(
                icon: item['icon'],
                label: item['label'],
                onTap: () => Navigator.pushNamed(context, item['route']),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {
              setState(() {
                _showAllMenu = !_showAllMenu;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _showAllMenu ? AppIcons.expandLess : AppIcons.expandMore,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 4),
                Text(
                  _showAllMenu
                      ? AppStrings.sembunyikan
                      : AppStrings.tampilkanSemua,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizes.fontMD,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(BuildContext context, int index) {
    final titles = [
      '[FEBI] Jadwal Ujian Komprehensif Periode April',
      '[SYARIAH] Pengumuman Beasiswa Semester Genap',
      '[FST] Info Seminar Nasional Teknologi 2026',
      '[USHULUDDIN] Agenda Wisuda Sarjana 2026',
    ];
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, RouteNames.beritaDetail),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppSizes.radiusMD),
                    topRight: Radius.circular(AppSizes.radiusMD),
                  ),
                ),
                child: Center(
                  child: Icon(
                    AppIcons.edom,
                    color: AppColors.white.withOpacity(0.5),
                    size: 40,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                index < titles.length ? titles[index] : 'Pengumuman ${index + 1}',
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
