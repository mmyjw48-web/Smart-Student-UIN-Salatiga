// lib/features/academic/screens/jadwal_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';

class JadwalScreen extends StatefulWidget {
  const JadwalScreen({super.key});

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  String _selectedSemester = 'Semester 4';
  bool _showDropdown = false;

  final List<String> _semesters = [
    'Semester 1', 'Semester 2', 'Semester 3', 'Semester 4'
  ];

  final List<Map<String, dynamic>> _jadwalData = [
    {
      'hari': 'Senin',
      'items': [
        {
          'jenis': 'Perkuliahan • 2 SKS',
          'waktu': '07:50-09:30',
          'mk': 'Wasathiyah Islam',
          'dosen': 'Prof., Dr., Achmad Maimun M.Ag.',
          'ruang': 'K3.B.308',
          'info': null,
        },
        {
          'jenis': 'Perkuliahan • 3 SKS',
          'waktu': '09:30-12:00',
          'mk': 'Pemrograman Web Berbasis Framework',
          'dosen': 'Ahmad Rois Syujak M.KOM.',
          'ruang': 'K3.B.203',
          'info': 'Pertemuan ke 11 tgl 2026-05-11 diubah ke tgl 2026-05-14',
        },
      ],
    },
    {
      'hari': 'Selasa',
      'items': [
        {
          'jenis': 'Perkuliahan • 2 SKS',
          'waktu': '07:50-09:30',
          'mk': 'Jaringan Nirkabel',
          'dosen': 'Bimo Haryo Setyoko M.Kom.',
          'ruang': 'K3.B.315',
          'info': null,
        },
        {
          'jenis': 'Perkuliahan • 3 SKS',
          'waktu': '09:30-12:00',
          'mk': 'Pengantar Keamanan Siber',
          'dosen': 'Joko Triyanto M.Kom.',
          'ruang': 'K3.B.315',
          'info': null,
        },
      ],
    },
    {
      'hari': 'Rabu',
      'items': [
        {
          'jenis': 'Perkuliahan • 3 SKS',
          'waktu': '09:30-12:00',
          'mk': 'Kecerdasan Buatan',
          'dosen': 'Angga Ekatama M.Kom.',
          'ruang': 'K3.B.204',
          'info': null,
        },
      ],
    },
    {
      'hari': 'Kamis',
      'items': [
        {
          'jenis': 'Perkuliahan • 3 SKS',
          'waktu': '09:30-12:00',
          'mk': 'Pemrograman Mobile Berbasis Hybrid',
          'dosen': 'Jehan Afwazi Ahmad',
          'ruang': 'K3.B.311',
          'info': null,
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(AppIcons.back, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Jadwal',
          style: TextStyle(
              color: AppColors.textWhite, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.download, color: AppColors.textWhite),
            onPressed: () {},
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          if (_showDropdown) setState(() => _showDropdown = false);
        },
        child: Stack(
          children: [
            Column(
              children: [
                // Semester filter bar
                Container(
                  color: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingMD, vertical: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _showDropdown = !_showDropdown),
                    child: Row(
                      children: [
                        const Icon(AppIcons.filter,
                            color: AppColors.textWhite, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _selectedSemester,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(AppIcons.chevronDown,
                            color: AppColors.textWhite, size: 18),
                      ],
                    ),
                  ),
                ),
                // Content
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.paddingMD),
                    itemCount: _jadwalData.length,
                    itemBuilder: (context, index) {
                      return _buildDayCard(_jadwalData[index]);
                    },
                  ),
                ),
              ],
            ),
            if (_showDropdown)
              Positioned(
                top: 0,
                left: 0,
                child: _buildDropdown(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Material(
      elevation: 4,
      child: Container(
        width: 200,
        color: AppColors.white,
        child: Column(
          children: _semesters.map((s) {
            return InkWell(
              onTap: () {
                setState(() {
                  _selectedSemester = s;
                  _showDropdown = false;
                });
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                child: Text(
                  s,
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
    );
  }

  Widget _buildDayCard(Map<String, dynamic> dayData) {
    final items = dayData['items'] as List;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppSizes.radiusRound),
              ),
              child: Text(
                dayData['hari'],
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ...items.asMap().entries.map((entry) {
            final item = entry.value as Map<String, dynamic>;
            final isLast = entry.key == items.length - 1;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingMD,
                    vertical: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item['jenis'],
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: AppSizes.fontSM,
                            ),
                          ),
                          Text(
                            item['waktu'],
                            style: const TextStyle(
                              fontSize: AppSizes.fontSM,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['mk'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: AppSizes.fontMD,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(AppIcons.dosenPengampu,
                              size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            'Dosen : ${item['dosen']}',
                            style: const TextStyle(
                              fontSize: AppSizes.fontSM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(AppIcons.location,
                              size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            'Ruang : ${item['ruang']}',
                            style: const TextStyle(
                              fontSize: AppSizes.fontSM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      if (item['info'] != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          item['info'],
                          style: const TextStyle(
                            fontSize: AppSizes.fontXS,
                            color: AppColors.statusDanger,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (!isLast)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            );
          }),
          // Decorative wave bottom
          if (items.any((item) => item['info'] != null))
            Container(
              height: 30,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.statusOrange],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(AppSizes.radiusMD),
                  bottomRight: Radius.circular(AppSizes.radiusMD),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
