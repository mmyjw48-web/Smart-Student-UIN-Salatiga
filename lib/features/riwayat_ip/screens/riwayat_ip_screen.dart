// lib/features/riwayat_ip/screens/riwayat_ip_screen.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/dummy_data/dummy_ip_history.dart';
import '../../../data/models/ip_history_model.dart';

class RiwayatIpScreen extends StatefulWidget {
  const RiwayatIpScreen({super.key});

  @override
  State<RiwayatIpScreen> createState() => _RiwayatIpScreenState();
}

class _RiwayatIpScreenState extends State<RiwayatIpScreen> {
  String _selectedSemester = 'Semua Semester';
  bool _showDropdown = false;

  List<IpHistoryModel> get _filteredData {
    if (_selectedSemester == 'Semua Semester') return dummyIpHistory;
    return dummyIpHistory
        .where((e) => e.semester == _selectedSemester)
        .toList();
  }

  final List<String> _semesterOptions = [
    'Semua Semester',
    'Semester 1',
    'Semester 2',
    'Semester 3',
    'Semester 4',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: AppStrings.riwayatIp),
      body: GestureDetector(
        onTap: () {
          if (_showDropdown) setState(() => _showDropdown = false);
        },
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Semester dropdown button
                  _buildSemesterDropdownButton(),
                  const SizedBox(height: 16),

                  // IPK Summary Card
                  _buildIpkCard(),
                  const SizedBox(height: 16),

                  // Chart card
                  _buildChartCard(),
                  const SizedBox(height: 16),

                  // Table card
                  _buildTableCard(),
                  const SizedBox(height: 24),

                  // Unduh button
                  CustomButton(
                    label: AppStrings.unduhTranskrip,
                    icon: AppIcons.download,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Transkip sedang diunduh...'),
                          backgroundColor: AppColors.primary,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            // Dropdown overlay
            if (_showDropdown) _buildDropdownOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildSemesterDropdownButton() {
    return GestureDetector(
      onTap: () => setState(() => _showDropdown = !_showDropdown),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppStrings.pilihSemester,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontLG,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.filter_alt, color: AppColors.textPrimary, size: 20),
        ],
      ),
    );
  }

  Widget _buildDropdownOverlay() {
    return Positioned(
      top: 0,
      right: 16,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(AppSizes.radiusSM),
        child: Container(
          width: 180,
          decoration: BoxDecoration(
            color: AppColors.softGray,
            borderRadius: BorderRadius.circular(AppSizes.radiusSM),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _semesterOptions.map((option) {
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedSemester = option;
                    _showDropdown = false;
                  });
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  child: Text(
                    option,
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
      ),
    );
  }

  Widget _buildIpkCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingLG),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            AppStrings.indeksPrestasi,
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppSizes.fontMD,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '4.00',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '62 ${AppStrings.sksDitempuh}',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppSizes.fontMD,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
          ),
        ],
      ),
      child: SizedBox(
        height: 180,
        child: LineChart(
          LineChartData(
            gridData: const FlGridData(show: false),
            titlesData: FlTitlesData(
              leftTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    final idx = value.toInt();
                    if (idx >= 0 && idx < dummyIpHistory.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Sem ${idx + 1}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ),
            borderData: FlBorderData(show: false),
            lineBarsData: [
              LineChartBarData(
                spots: dummyIpHistory.asMap().entries.map((e) {
                  return FlSpot(e.key.toDouble(), e.value.ips);
                }).toList(),
                isCurved: true,
                color: AppColors.accentLight,
                barWidth: 2.5,
                dotData: FlDotData(
                  show: true,
                  getDotPainter: (spot, percent, bar, index) {
                    return FlDotCirclePainter(
                      radius: 5,
                      color: AppColors.primary,
                      strokeWidth: 2,
                      strokeColor: AppColors.primary,
                    );
                  },
                ),
                belowBarData: BarAreaData(
                  show: true,
                  color: AppColors.accentLight.withOpacity(0.1),
                ),
              ),
            ],
            minY: 3.0,
            maxY: 4.2,
          ),
        ),
      ),
    );
  }

  Widget _buildTableCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        child: Table(
          border: TableBorder.all(color: AppColors.border, width: 0.5),
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(1.2),
            2: FlexColumnWidth(1.5),
            3: FlexColumnWidth(1.5),
          },
          children: [
            // Header
            TableRow(
              decoration:
                  const BoxDecoration(color: AppColors.white),
              children: [
                _tableCell(AppStrings.semester, isHeader: true),
                _tableCell(AppStrings.ips, isHeader: true),
                _tableCell(AppStrings.bebanSks, isHeader: true),
                _tableCell(AppStrings.status, isHeader: true),
              ],
            ),
            // Data rows
            ..._filteredData.map((e) => TableRow(
                  children: [
                    _tableCell(e.semester),
                    _tableCell(e.ips.toStringAsFixed(2)),
                    _tableCell(e.bebanSks.toString()),
                    _tableCell(e.status),
                  ],
                )),
            // Empty row to show structure when no data
            if (_filteredData.isEmpty)
              TableRow(
                children: [
                  _tableCell(''),
                  _tableCell(''),
                  _tableCell(''),
                  _tableCell(''),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Text(
        text,
        style: TextStyle(
          fontSize: AppSizes.fontSM,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          color: AppColors.textPrimary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
