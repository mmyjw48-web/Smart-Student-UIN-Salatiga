// lib/core/services/reminder_service.dart
import 'package:flutter/material.dart';
import '../../data/models/reminder_model.dart';
import '../../data/dummy_data/dummy_reminders.dart';

class ReminderService extends ChangeNotifier {
  static final ReminderService _instance = ReminderService._internal();
  factory ReminderService() => _instance;
  ReminderService._internal();

  final List<ReminderModel> _reminders = List.from(dummyReminders);

  List<ReminderModel> get reminders => List.unmodifiable(_reminders);

  List<ReminderModel> byCategory(String category) =>
      _reminders.where((r) => r.category == category).toList();

  void add(ReminderModel reminder) {
    _reminders.add(reminder);
    notifyListeners();
  }

  void toggleActive(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      _reminders[index].isActive = !_reminders[index].isActive;
      notifyListeners();
    }
  }

  void delete(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
