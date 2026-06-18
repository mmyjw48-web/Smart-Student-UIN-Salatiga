// lib/data/dummy_data/dummy_reminders.dart
import '../models/reminder_model.dart';

List<ReminderModel> dummyReminders = [
  ReminderModel(
    id: '1',
    title: 'Alarm Pagi',
    notes: 'Bangun dan persiapkan kuliah',
    time: '09:00 AM',
    day: 'Sunday',
    date: 'Sun, 21 May 2026',
    category: 'Alarm',
    isActive: true,
  ),
  ReminderModel(
    id: '2',
    title: 'Bayar UKT Semester 5',
    notes: 'Jangan lupa bayar UKT sebelum batas waktu',
    time: '09:00 AM',
    day: 'Sunday',
    date: 'Sun, 21 May 2026',
    category: 'Bayar UKT',
    isActive: false,
  ),
  ReminderModel(
    id: '3',
    title: 'Input KRS Semester 5',
    notes: 'Input KRS sebelum batas waktu',
    time: '09:00 AM',
    day: 'Sunday',
    date: 'Sun, 21 May 2026',
    category: 'KRS',
    isActive: true,
  ),
  ReminderModel(
    id: '4',
    title: 'Presensi Kuliah',
    notes: 'Jangan lupa absen kuliah',
    time: '09:00 AM',
    day: 'Sunday',
    date: 'Sun, 21 May 2026',
    category: 'Alarm',
    isActive: true,
  ),
];
