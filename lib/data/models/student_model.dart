// lib/data/models/student_model.dart
class StudentModel {
  final String name;
  final String nim;
  final String fakultas;
  final String programStudi;
  final double ipk;
  final int jumlahSks;
  final String statusMahasiswa;
  final int semesterDitempuh;
  final String namaAyah;
  final String namaIbu;
  final String namaPerangkat;

  const StudentModel({
    required this.name,
    required this.nim,
    required this.fakultas,
    required this.programStudi,
    required this.ipk,
    required this.jumlahSks,
    required this.statusMahasiswa,
    required this.semesterDitempuh,
    required this.namaAyah,
    required this.namaIbu,
    required this.namaPerangkat,
  });
}
