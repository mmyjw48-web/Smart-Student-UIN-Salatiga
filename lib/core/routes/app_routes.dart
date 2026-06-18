// lib/core/routes/app_routes.dart
import 'package:flutter/material.dart';
import 'route_names.dart';
import '../../features/main_navigation/screens/main_navigation_screen.dart';
import '../../features/notifications/screens/notification_detail_screen.dart';
import '../../features/reminder/screens/reminder_list_screen.dart';
import '../../features/reminder/screens/create_reminder_screen.dart';
import '../../features/reminder/screens/reminder_day_screen.dart';
import '../../features/krs/screens/krs_menu_screen.dart';
import '../../features/krs/screens/kartu_rencana_studi_screen.dart';
import '../../features/krs/screens/input_krs_screen.dart';
import '../../features/krs/screens/cetak_krs_screen.dart';
import '../../features/academic/screens/jadwal_screen.dart';
import '../../features/academic/screens/presensi_screen.dart';
import '../../features/academic/screens/kehadiran_screen.dart';
import '../../features/academic/screens/penawaran_mk_screen.dart';
import '../../features/academic/screens/khs_screen.dart';
import '../../features/academic/screens/edom_screen.dart';
import '../../features/academic/screens/riwayat_input_pmk_screen.dart';
import '../../features/academic/screens/input_pmk_screen.dart';
import '../../features/riwayat_ip/screens/riwayat_ip_screen.dart';
import '../../features/tuition/screens/biaya_kuliah_screen.dart';
import '../../features/account/screens/profile_screen.dart';
import '../../features/account/screens/e_ktm_screen.dart';
import '../../features/account/screens/change_password_screen.dart';
import '../../features/account/screens/help_screen.dart';
import '../../features/account/screens/terms_screen.dart';
import '../../features/account/screens/about_app_screen.dart';
import '../../features/language/screens/language_screen.dart';
import '../../features/news/screens/berita_detail_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> get routes {
    return {
      RouteNames.main: (_) => const MainNavigationScreen(),
      RouteNames.notifikasiDetail: (_) => const NotificationDetailScreen(),
      RouteNames.reminderList: (_) => const ReminderListScreen(),
      RouteNames.createReminder: (_) => const CreateReminderScreen(),
      RouteNames.reminderDay: (_) => const ReminderDayScreen(),
      RouteNames.krsMenu: (_) => const KrsMenuScreen(),
      RouteNames.kartuRencanaStudi: (_) => const KartuRencanaStudiScreen(),
      RouteNames.inputKrs: (_) => const InputKrsScreen(),
      RouteNames.cetakKrs: (_) => const CetakKrsScreen(),
      RouteNames.jadwal: (_) => const JadwalScreen(),
      RouteNames.presensi: (_) => const PresensiScreen(),
      RouteNames.kehadiran: (_) => const KehadiranScreen(),
      RouteNames.penawaranMk: (_) => const PenawaranMkScreen(),
      RouteNames.khs: (_) => const KhsScreen(),
      RouteNames.edom: (_) => const EdomScreen(),
      RouteNames.riwayatIp: (_) => const RiwayatIpScreen(),
      RouteNames.biayaKuliah: (_) => const BiayaKuliahScreen(),
      RouteNames.profil: (_) => const ProfileScreen(),
      RouteNames.eKtm: (_) => const EKtmScreen(),
      RouteNames.gantiPassword: (_) => const ChangePasswordScreen(),
      RouteNames.help: (_) => const HelpScreen(),
      RouteNames.terms: (_) => const TermsScreen(),
      RouteNames.aboutApp: (_) => const AboutAppScreen(),
      RouteNames.language: (_) => const LanguageScreen(),
      RouteNames.beritaDetail: (_) => const BeritaDetailScreen(),
      RouteNames.riwayatInputPmk: (_) => const RiwayatInputPmkScreen(),
      RouteNames.inputPmk: (_) => const InputPmkScreen(),
    };
  }
}
