// lib/features/krs/screens/kartu_rencana_studi_screen.dart
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/krs_pdf_generator.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/dummy_data/dummy_krs.dart';
import '../../../data/models/krs_model.dart';
import 'dart:typed_data';

class KartuRencanaStudiScreen extends StatefulWidget {
  const KartuRencanaStudiScreen({super.key});

  @override
  State<KartuRencanaStudiScreen> createState() =>
      _KartuRencanaStudiScreenState();
}

class _KartuRencanaStudiScreenState extends State<KartuRencanaStudiScreen> {
  bool _isPrinting = false;

  Future<void> _printKrs() async {
    setState(() => _isPrinting = true);

    try {
      final pdfList = await KrsPdfGenerator.generate();

      final Uint8List pdfBytes = Uint8List.fromList(pdfList);

      await Printing.sharePdf(
        bytes: pdfBytes,
        filename: 'KRS_Semester4.pdf',
      );
    } catch (e) {
      debugPrint('Print error: $e');
    } finally {
      setState(() => _isPrinting = false);
    }
  }

  Future<void> _shareKrsByEmail() async {
    setState(() => _isPrinting = true);
    try {
      final List<int> pdfList = await KrsPdfGenerator.generate();

      final Uint8List pdfBytes = Uint8List.fromList(pdfList);

      await Printing.sharePdf(
        bytes: pdfBytes,
        filename: 'KRS_Semester4.pdf',
      );
    } catch (e) {
      debugPrint('Share PDF error: $e');
    } finally {
      if (mounted) setState(() => _isPrinting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: const CustomAppBar(title: AppStrings.kartuRencanaStudi),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                children: [
                  _buildInfoCard(),
                  const SizedBox(height: 16),
                  ...dummyKrs.map((krs) => _buildKrsCourseCard(krs)),
                ],
              ),
            ),
          ),
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.skyBlue,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(
            color: AppColors.skyBlue.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(AppStrings.informasi,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontLG)),
          const SizedBox(height: 8),
          const Text(AppStrings.krsSemester,
              style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontSM)),
          const Text('4',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: AppSizes.fontXL,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          const Text(AppStrings.jumlahSksDisetujui,
              style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: AppColors.textPrimary,
                  fontSize: AppSizes.fontSM)),
          Text(
            '${dummyKrs.fold<int>(0, (s, k) => s + k.jumlahSks)} SKS',
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppSizes.fontXL,
                color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          const Divider(color: AppColors.white),
          const SizedBox(height: 4),
          const Text(
            'Untuk melihat KRS semester sebelumnya silahkan akses menu KHS',
            style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: AppSizes.fontSM),
          ),
        ],
      ),
    );
  }

  Widget _buildKrsCourseCard(KrsModel krs) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMD, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSizes.radiusMD),
                topRight: Radius.circular(AppSizes.radiusMD),
              ),
            ),
            child: Text(krs.namaMk,
                style: const TextStyle(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.fontMD)),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMD),
            child: Column(
              children: [
                Row(children: [
                  _buildDetailItem(AppIcons.kodeKm, 'Kode MK', krs.kodeMk),
                  _buildDetailItem(AppIcons.paketSemester, 'Paket Semester',
                      krs.paketSemester.toString()),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  _buildDetailItem(AppIcons.jumlahSks, 'Jumlah SKS',
                      krs.jumlahSks.toString()),
                  _buildDetailItem(AppIcons.kelas, 'Kelas', krs.kelas),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  _buildDetailItem(AppIcons.dosenPengampu, 'Dosen Pengampu',
                      krs.dosenPengampu),
                  _buildDetailItem(AppIcons.jadwalKrs, 'Jadwal', krs.jadwal),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: AppColors.green),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: AppSizes.fontXS,
                        color: AppColors.green,
                        fontWeight: FontWeight.w600)),
                Text(value,
                    style: const TextStyle(
                        fontSize: AppSizes.fontSM,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMD),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, -2))
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomButton(
            label: _isPrinting ? 'Menyiapkan PDF...' : AppStrings.cetakKrs,
            icon: AppIcons.print,
            backgroundColor: AppColors.primary,
            onTap: _isPrinting ? null : _printKrs,
          ),
          const SizedBox(height: 10),
          CustomButton(
            label: AppStrings.kirimViaEmail,
            icon: AppIcons.email,
            isOutlined: true,
            onTap: _isPrinting ? null : _shareKrsByEmail,
          ),
        ],
      ),
    );
  }
}
