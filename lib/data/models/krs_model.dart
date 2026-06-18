// lib/data/models/krs_model.dart
class KrsModel {
  final String kodeMk;
  final String namaMk;
  final int paketSemester;
  final int jumlahSks;
  final String kelas;
  final String dosenPengampu;
  final String jadwal;

  const KrsModel({
    required this.kodeMk,
    required this.namaMk,
    required this.paketSemester,
    required this.jumlahSks,
    required this.kelas,
    required this.dosenPengampu,
    required this.jadwal,
  });
}
