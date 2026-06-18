// lib/core/utils/krs_pdf_generator.dart
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../data/dummy_data/dummy_krs.dart';
import '../../data/dummy_data/dummy_student.dart';
import 'dart:typed_data';

class KrsPdfGenerator {
  static Future<Uint8List> generate() async {
    final pdf = pw.Document();

    final student = dummyStudent;
    final krsData = dummyKrs;

    final headerStyle = pw.TextStyle(
      fontSize: 9,
      fontWeight: pw.FontWeight.bold,
    );
    final bodyStyle = const pw.TextStyle(fontSize: 8);
    final titleStyle = pw.TextStyle(
      fontSize: 11,
      fontWeight: pw.FontWeight.bold,
    );
    final subTitleStyle = pw.TextStyle(
      fontSize: 9,
      fontWeight: pw.FontWeight.bold,
    );

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ── HEADER ──
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Logo placeholder circle
                  pw.Container(
                    width: 52,
                    height: 52,
                    decoration: pw.BoxDecoration(
                      shape: pw.BoxShape.circle,
                      border: pw.Border.all(
                          color: PdfColors.grey600, width: 1),
                    ),
                    child: pw.Center(
                      child: pw.Text('LOGO',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                  ),
                  pw.SizedBox(width: 10),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Text(
                          'Institut Agama Islam Negeri Salatiga',
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'Jalan Lingkar Salatiga Km. 02, Kec. Sidorejo, Salatiga.'
                          ' Telepon (0298) 323706 Faksimili (0298) 323433',
                          style: const pw.TextStyle(fontSize: 7.5),
                          textAlign: pw.TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 6),
              pw.Divider(thickness: 1.5, color: PdfColors.black),
              pw.Divider(thickness: 0.5, color: PdfColors.black),
              pw.SizedBox(height: 8),

              // ── TITLE ──
              pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text('KARTU RENCANA STUDI', style: titleStyle),
                    pw.Text(
                      'TAHUN AJARAN 2025 / 2026 SEMESTER GENAP',
                      style: subTitleStyle,
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),

              // ── STUDENT INFO ──
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Left column
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _infoRow('Jurusan',
                            'S1 - ${student.programStudi}', bodyStyle),
                        _infoRow('Tahun Akademik', '2025 / 2026', bodyStyle),
                        _infoRow('Semester',
                            student.semesterDitempuh.toString(), bodyStyle),
                      ],
                    ),
                  ),
                  pw.SizedBox(width: 16),
                  // Right column
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _infoRow('NIM', student.nim, bodyStyle),
                        _infoRow('Nama Mahasiswa',
                            student.name.toUpperCase(), bodyStyle),
                        _infoRow('Dosen P.A.',
                            'Ahmad Rois Syujak, M.Kom.', bodyStyle),
                      ],
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 10),

              // ── TABLE ──
              pw.Table(
                border: pw.TableBorder.all(
                    color: PdfColors.black, width: 0.5),
                columnWidths: {
                  0: const pw.FixedColumnWidth(22),  // No
                  1: const pw.FixedColumnWidth(52),  // Kode
                  2: const pw.FlexColumnWidth(3),    // Mata Kuliah
                  3: const pw.FixedColumnWidth(22),  // SKS
                  4: const pw.FlexColumnWidth(2.5),  // Dosen
                  5: const pw.FixedColumnWidth(26),  // Kelas
                  6: const pw.FixedColumnWidth(44),  // Ruang
                  7: const pw.FixedColumnWidth(38),  // Hari
                  8: const pw.FixedColumnWidth(44),  // Jam
                },
                children: [
                  // Header row
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(
                        color: PdfColors.grey200),
                    children: [
                      _tableHeader('No.', headerStyle),
                      _tableHeader('Kode', headerStyle),
                      _tableHeader('Mata Kuliah', headerStyle),
                      _tableHeader('SKS', headerStyle),
                      _tableHeader('Dosen', headerStyle),
                      _tableHeader('Kelas', headerStyle),
                      _tableHeader('Ruang', headerStyle),
                      _tableHeader('Hari', headerStyle),
                      _tableHeader('Jam', headerStyle),
                    ],
                  ),
                  // Data rows
                  ...krsData.asMap().entries.map((entry) {
                    final i = entry.key;
                    final krs = entry.value;
                    final parts = krs.jadwal.split(', ');
                    final hari =
                        parts.isNotEmpty ? parts[0].toUpperCase() : '';
                    final jamParts =
                        parts.length > 1 ? parts[1].split(' ') : [];
                    final jam = jamParts.isNotEmpty ? jamParts[0] : '';

                    return pw.TableRow(
                      children: [
                        _tableCell('${i + 1}', bodyStyle,
                            align: pw.TextAlign.center),
                        _tableCell(krs.kodeMk, bodyStyle),
                        _tableCell(krs.namaMk, bodyStyle),
                        _tableCell(krs.jumlahSks.toString(), bodyStyle,
                            align: pw.TextAlign.center),
                        _tableCell(krs.dosenPengampu, bodyStyle),
                        _tableCell(krs.kelas, bodyStyle,
                            align: pw.TextAlign.center),
                        _tableCell(
                            _extractRuang(krs.jadwal), bodyStyle,
                            align: pw.TextAlign.center),
                        _tableCell(hari, bodyStyle,
                            align: pw.TextAlign.center),
                        _tableCell(jam, bodyStyle,
                            align: pw.TextAlign.center),
                      ],
                    );
                  }),
                  // Total row
                  pw.TableRow(
                    children: [
                      pw.Container(),
                      _tableCell('J U M L A H',
                          pw.TextStyle(
                              fontSize: 8,
                              fontWeight: pw.FontWeight.bold),
                          span: 2),
                      _tableCell(
                        krsData
                            .fold<int>(
                                0, (s, k) => s + k.jumlahSks)
                            .toString(),
                        pw.TextStyle(
                            fontSize: 8,
                            fontWeight: pw.FontWeight.bold),
                        align: pw.TextAlign.center,
                      ),
                      pw.Container(),
                      pw.Container(),
                      pw.Container(),
                      pw.Container(),
                      pw.Container(),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 24),

              // ── SIGNATURES ──
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    children: [
                      pw.Text('Dosen Pembimbing Akademik,',
                          style: bodyStyle),
                      pw.SizedBox(height: 40),
                      pw.Text('Ahmad Rois Syujak, M.Kom.',
                          style: subTitleStyle),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    children: [
                      pw.Text(
                        'Salatiga, ${_todayDate()}',
                        style: bodyStyle,
                      ),
                      pw.Text('Mahasiswa,', style: bodyStyle),
                      pw.SizedBox(height: 40),
                      pw.Text(
                        student.name.toUpperCase(),
                        style: subTitleStyle,
                      ),
                      pw.Text(student.nim, style: bodyStyle),
                    ],
                  ),
                ],
              ),

              pw.Spacer(),

              // Footer
              pw.Center(
                child: pw.Text(
                  'Powered by Smart Student - UIN Salatiga',
                  style: const pw.TextStyle(
                      fontSize: 7, color: PdfColors.grey600),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _infoRow(
      String label, String value, pw.TextStyle style) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 90,
            child: pw.Text(label, style: style),
          ),
          pw.Text(': ', style: style),
          pw.Expanded(child: pw.Text(value, style: style)),
        ],
      ),
    );
  }

  static pw.Widget _tableHeader(String text, pw.TextStyle style) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 3, vertical: 4),
      child: pw.Text(text,
          style: style, textAlign: pw.TextAlign.center),
    );
  }

  static pw.Widget _tableCell(String text, pw.TextStyle style,
      {pw.TextAlign align = pw.TextAlign.left, int span = 1}) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 3, vertical: 3),
      child: pw.Text(text, style: style, textAlign: align),
    );
  }

  static String _extractRuang(String jadwal) {
    final match = RegExp(r'\(([^)]+)\)').firstMatch(jadwal);
    return match?.group(1) ?? '';
  }

  static String _todayDate() {
    final now = DateTime.now();
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }
}
