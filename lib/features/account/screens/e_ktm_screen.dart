// lib/features/account/screens/e_ktm_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data/dummy_student.dart';

class EKtmScreen extends StatefulWidget {
  const EKtmScreen({super.key});

  @override
  State<EKtmScreen> createState() => _EKtmScreenState();
}

class _EKtmScreenState extends State<EKtmScreen> {
  int _selectedTab = 0; // 0 = QR, 1 = Barcode

  @override
  Widget build(BuildContext context) {
    final student = dummyStudent;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: 'E-KTM'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          children: [
            // KTM Card
            _buildKtmCard(student),
            const SizedBox(height: 20),

            // Tab switcher
            Container(
              decoration: BoxDecoration(
                color: AppColors.softGray,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
              ),
              child: Row(
                children: [
                  _buildTabButton('QR Code', 0),
                  _buildTabButton('Barcode', 1),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // QR Code or Barcode
            if (_selectedTab == 0) _buildQrCode() else _buildBarcode(),

            const SizedBox(height: 16),

            // Warning text
            const Text(
              'Gunakan QR Code Diatas Hanya Untuk Keperluan Akademik',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.statusDanger,
                fontWeight: FontWeight.w600,
                fontSize: AppSizes.fontSM,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildKtmCard(student) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            decoration: const BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusMD),
                topRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
            child: const Column(
              children: [
                Text(
                  'KEMENTERIAN AGAMA REPUBLIK INDONESIA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.fontSM,
                  ),
                ),
                Text(
                  'UNIVERSITAS ISLAM NEGERI SALATIGA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.fontMD,
                  ),
                ),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Photo placeholder
                Container(
                  width: 70,
                  height: 85,
                  color: AppColors.white.withOpacity(0.15),
                  child: const Icon(
                    AppIcons.profile,
                    color: AppColors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(width: 12),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.textWhite,
                          fontWeight: FontWeight.bold,
                          fontSize: AppSizes.fontMD,
                        ),
                      ),
                      Text(
                        student.nim,
                        style: const TextStyle(
                          color: AppColors.textWhite,
                          fontSize: AppSizes.fontSM,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'FAKULTAS ${student.fakultas}',
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.85),
                          fontSize: AppSizes.fontSM,
                        ),
                      ),
                      Text(
                        'S1 - ${student.programStudi.toUpperCase()}',
                        style: TextStyle(
                          color: AppColors.white.withOpacity(0.85),
                          fontSize: AppSizes.fontSM,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Footer
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: const BoxDecoration(
              color: Color(0xFFD4A017),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(AppSizes.radiusMD),
                bottomRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
            child: const Center(
              child: Text(
                'www.uinsalatiga.ac.id',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: AppSizes.fontSM,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String label, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSizes.radiusSM),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? AppColors.textWhite
                    : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQrCode() {
    return Container(
      width: 220,
      height: 220,
      color: Colors.black,
      child: CustomPaint(
        painter: _QrPainter(),
      ),
    );
  }

  Widget _buildBarcode() {
    return Container(
      width: double.infinity,
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomPaint(
        painter: _BarcodePainter(),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    final whitePaint = Paint()..color = Colors.white;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), whitePaint);

    // Draw simplified QR pattern
    final cellSize = size.width / 10;

    // Corners
    for (var corner in [
      [0.0, 0.0],
      [7.0 * cellSize, 0.0],
      [0.0, 7.0 * cellSize]
    ]) {
      canvas.drawRect(
        Rect.fromLTWH(corner[0], corner[1], 3 * cellSize, 3 * cellSize),
        paint,
      );
      canvas.drawRect(
        Rect.fromLTWH(corner[0] + cellSize * 0.5, corner[1] + cellSize * 0.5,
            2 * cellSize, 2 * cellSize),
        whitePaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(corner[0] + cellSize, corner[1] + cellSize, cellSize,
            cellSize),
        paint,
      );
    }

    // Random data cells
    final cells = [
      [4, 1], [5, 2], [3, 3], [6, 4], [4, 5],
      [5, 6], [3, 7], [7, 3], [8, 5], [9, 2],
      [4, 8], [6, 9], [8, 8], [3, 9], [7, 7],
    ];
    for (final cell in cells) {
      canvas.drawRect(
        Rect.fromLTWH(
            cell[0] * cellSize, cell[1] * cellSize, cellSize, cellSize),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    final widths = [2.0, 1.0, 3.0, 1.0, 2.0, 1.0, 4.0, 1.0, 2.0, 1.0, 3.0,
        2.0, 1.0, 4.0, 1.0, 2.0, 3.0, 1.0, 2.0, 1.0, 4.0, 1.0, 2.0];
    double x = 0;
    bool draw = true;
    for (final w in widths) {
      if (draw) {
        canvas.drawRect(Rect.fromLTWH(x, 0, w * 4, size.height), paint);
      }
      x += w * 4;
      draw = !draw;
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
