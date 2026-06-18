// lib/features/reminder/screens/create_reminder_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/services/reminder_service.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/models/reminder_model.dart';

class CreateReminderScreen extends StatefulWidget {
  const CreateReminderScreen({super.key});

  @override
  State<CreateReminderScreen> createState() => _CreateReminderScreenState();
}

class _CreateReminderScreenState extends State<CreateReminderScreen> {
  final ReminderService _service = ReminderService();

  int _selectedHour = 9;
  int _selectedMinute = 0;
  bool _isAm = true;

  final List<String> _days = ['Sun', 'Mon', 'Tues', 'Wed', 'Thurs', 'Fri', 'Sat'];
  final Set<String> _selectedDays = {'Sun'};
  String _selectedCategory = 'Alarm';
  final List<String> _categories = ['Alarm', 'KRS', 'Bayar UKT'];

  DateTime _selectedDate = DateTime.now();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String get _formattedDate {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    const weekdays = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    final d = _selectedDate;
    return '${weekdays[d.weekday - 1]}, ${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String get _dayLabel {
    const weekdays = ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'];
    return weekdays[_selectedDate.weekday - 1];
  }

  String get _timeString {
    final h = _selectedHour.toString().padLeft(2, '0');
    final m = _selectedMinute.toString().padLeft(2, '0');
    return '$h:$m ${_isAm ? 'AM' : 'PM'}';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _onCreateReminder() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul tidak boleh kosong'),
          backgroundColor: AppColors.statusDanger,
        ),
      );
      return;
    }

    final newReminder = ReminderModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      notes: _notesController.text.trim(),
      time: _timeString,
      day: _dayLabel,
      date: _formattedDate,
      category: _selectedCategory,
      isActive: true,
    );

    _service.add(newReminder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(AppStrings.reminderBerhasilDibuat),
        backgroundColor: AppColors.primary,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: AppStrings.createNewReminder),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTimePicker(),
            const SizedBox(height: 16),
            _buildDaySelector(),
            const SizedBox(height: 12),
            _buildDateAndCategoryRow(),
            const SizedBox(height: 20),
            _buildInputCard(
              label: AppStrings.title,
              controller: _titleController,
              hint: 'Masukkan judul reminder',
            ),
            const SizedBox(height: 12),
            _buildInputCard(
              label: AppStrings.notes,
              controller: _notesController,
              hint: 'Masukkan catatan',
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
              child: CustomButton(
                label: AppStrings.createNewReminder,
                icon: AppIcons.add,
                onTap: _onCreateReminder,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTimePicker() {
    return SizedBox(
      height: 180,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Hour
          SizedBox(
            width: 72,
            child: ListWheelScrollView.useDelegate(
              itemExtent: 36,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),
              controller: FixedExtentScrollController(initialItem: _selectedHour),
              onSelectedItemChanged: (val) {
                setState(() => _selectedHour = val % 12 == 0 ? 12 : val % 12);
              },
              childDelegate: ListWheelChildBuilderDelegate(
                builder: (context, index) {
                  final h = index % 12 == 0 ? 12 : index % 12;
                  final isSel = h == _selectedHour;
                  return Center(
                    child: Text(
                      h.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: isSel ? 32 : 20,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                        color: isSel ? AppColors.textPrimary : AppColors.textHint,
                      ),
                    ),
                  );
                },
                childCount: 144,
              ),
            ),
          ),
          const Text(':',
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary)),
          // Minute
          SizedBox(
            width: 72,
            child: ListWheelScrollView.useDelegate(
              itemExtent: 36,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),
              controller: FixedExtentScrollController(initialItem: _selectedMinute),
              onSelectedItemChanged: (val) {
                setState(() => _selectedMinute = val % 60);
              },
              childDelegate: ListWheelChildBuilderDelegate(
                builder: (context, index) {
                  final m = index % 60;
                  final isSel = m == _selectedMinute;
                  return Center(
                    child: Text(
                      m.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: isSel ? 32 : 20,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                        color: isSel ? AppColors.textPrimary : AppColors.textHint,
                      ),
                    ),
                  );
                },
                childCount: 600,
              ),
            ),
          ),
          // AM/PM
          SizedBox(
            width: 60,
            child: ListWheelScrollView(
              itemExtent: 36,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: (val) =>
                  setState(() => _isAm = val == 0),
              children: ['AM', 'PM'].asMap().entries.map((e) {
                final isSel = (e.key == 0 && _isAm) || (e.key == 1 && !_isAm);
                return Center(
                  child: Text(e.value,
                      style: TextStyle(
                        fontSize: isSel ? 24 : 18,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                        color: isSel ? AppColors.textPrimary : AppColors.textHint,
                      )),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
      child: Row(
        children: _days.map((day) {
          final isSel = _selectedDays.contains(day);
          return GestureDetector(
            onTap: () => setState(() {
              if (isSel) {
                _selectedDays.remove(day);
              } else {
                _selectedDays.add(day);
              }
            }),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSel ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                border: Border.all(color: AppColors.primary, width: 1.2),
              ),
              child: Text(day,
                  style: TextStyle(
                    fontSize: AppSizes.fontSM,
                    fontWeight: FontWeight.w500,
                    color: isSel ? AppColors.textWhite : AppColors.textPrimary,
                  )),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDateAndCategoryRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
      child: Row(
        children: [
          // Date button
          GestureDetector(
            onTap: _pickDate,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.softGray,
                borderRadius: BorderRadius.circular(AppSizes.radiusSM),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(AppIcons.jadwal,
                      size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 6),
                  Text(_formattedDate,
                      style: const TextStyle(
                          fontSize: AppSizes.fontSM,
                          color: AppColors.textPrimary)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Category picker
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCategory = val);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputCard({
    required String label,
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMD),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: AppSizes.fontMD,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: maxLines,
              style: const TextStyle(fontSize: AppSizes.fontMD),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: AppColors.textHint),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  borderSide:
                      const BorderSide(color: AppColors.primary, width: 1),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
