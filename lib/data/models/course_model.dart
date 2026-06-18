// lib/data/models/course_model.dart
class CourseModel {
  final String name;
  final String dosen;
  final int sks;
  final String kelas;
  final double bobotNilai;
  final String grade;
  final int semester;
  final int pertemuan;
  final int hadir;

  const CourseModel({
    required this.name,
    required this.dosen,
    required this.sks,
    required this.kelas,
    required this.bobotNilai,
    required this.grade,
    required this.semester,
    this.pertemuan = 0,
    this.hadir = 0,
  });
}
