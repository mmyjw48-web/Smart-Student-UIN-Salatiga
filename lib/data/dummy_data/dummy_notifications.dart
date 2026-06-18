// lib/data/dummy_data/dummy_notifications.dart
import '../models/notification_model.dart';

final List<NotificationModel> dummyNotifications = [
  NotificationModel(
    id: '1',
    title: 'Pembayaran Tagihan Berhasil',
    body: 'Terima kasih telah melakukan pembayaran UKT Semester 4.',
    date: 'Senin, 28 Juli 2025 10:43 WIB',
    isRead: true,
  ),
  NotificationModel(
    id: '2',
    title: 'Jangan pusing belum dapat tempat...',
    body: 'Prima magang itu platform bantu kamu cari tempat magang terbaik.',
    isRead: false,
  ),
  NotificationModel(
    id: '3',
    title: 'Info Magang BPJS Cabang Ungaran',
    body: 'Kami mengundang Anda untuk berpartisipasi dalam program magang BPJS.',
    isRead: false,
  ),
  NotificationModel(
    id: '4',
    title: 'Info Magang Telkom',
    body: 'Kami mengundang Anda untuk berpartisipasi dalam program magang Telkom.',
    isRead: false,
  ),
  NotificationModel(
    id: '5',
    title: 'Pembayaran Tagihan Berhasil',
    body: 'Terima kasih telah melakukan pembayaran UKT Semester 3.',
    date: 'Senin, 03 Februari 2025 09:38 WIB',
    isRead: true,
  ),
  NotificationModel(
    id: '6',
    title: 'SURVEY SOSIALISASI DAN PENGE...',
    body: 'Kami mengundang Anda untuk berpartisipasi dalam survey sosialisasi.',
    isRead: false,
  ),
  NotificationModel(
    id: '7',
    title: 'UIN Salatiga mengadakan Expo Ke...',
    body: 'Ayo datang dan ikuti lomba di Expo Kemahasiswaan UIN Salatiga.',
    isRead: false,
  ),
  NotificationModel(
    id: '8',
    title: 'Ayo datang dan ikuti lomba di Expo ...',
    body: 'Ayo datang dan ikuti lomba di Expo Kemahasiswaan 2025.',
    isRead: false,
  ),
  NotificationModel(
    id: '9',
    title: 'Pengumuman Jadwal Ujian Akhir Semester',
    body: 'Jadwal Ujian Akhir Semester Genap 2025/2026 telah diterbitkan.',
    isRead: false,
  ),
];
