// lib/data/models/reminder_model.dart
class ReminderModel {
  final String id;
  final String title;
  final String notes;
  final String time; // e.g. "09:00 AM"
  final String day;  // e.g. "Sunday"
  final String date; // e.g. "Sun, 21 May 2026"
  final String category; // Alarm, KRS, Bayar UKT
  bool isActive;

  ReminderModel({
    required this.id,
    required this.title,
    required this.notes,
    required this.time,
    required this.day,
    required this.date,
    required this.category,
    this.isActive = true,
  });
}
