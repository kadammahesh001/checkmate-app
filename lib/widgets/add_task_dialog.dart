import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../utils/constants.dart';

class AddTaskDialog extends StatefulWidget {
  final Task? existingTask;
  const AddTaskDialog({super.key, this.existingTask});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final _formKey = GlobalKey<FormState>();

  bool get isEditMode => widget.existingTask != null;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existingTask?.title ?? '');
    _descCtrl = TextEditingController(text: widget.existingTask?.description ?? '');
    if (isEditMode) {
      _selectedDate = widget.existingTask!.dateTime;
      _selectedTime = TimeOfDay.fromDateTime(widget.existingTask!.dateTime);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.gold, onPrimary: Colors.black,
            surface: AppColors.card, onSurface: AppColors.textPrimary,
          ),
          dialogBackgroundColor: AppColors.surface,
        ),
        child: child!,
      ),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.gold, onPrimary: Colors.black,
            surface: AppColors.card, onSurface: AppColors.textPrimary,
          ),
          dialogBackgroundColor: AppColors.surface,
        ),
        child: child!,
      ),
    );
    if (time != null) setState(() => _selectedTime = time);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select both date and time'),
          backgroundColor: AppColors.pending,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    final dateTime = DateTime(
      _selectedDate!.year, _selectedDate!.month, _selectedDate!.day,
      _selectedTime!.hour, _selectedTime!.minute,
    );
    Navigator.of(context).pop({
      'title': _titleCtrl.text.trim(),
      'description': _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      'dateTime': dateTime,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: AppColors.gold.withOpacity(0.3))),
      ),
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4,
                decoration: BoxDecoration(color: AppColors.textMuted, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text(isEditMode ? AppStrings.editTask : AppStrings.addTask,
                style: const TextStyle(color: AppColors.gold, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              _field(_titleCtrl, AppStrings.taskTitle, Icons.task_alt_rounded, validator: (v) =>
                v == null || v.trim().isEmpty ? 'Title is required' : null),
              const SizedBox(height: 16),
              _field(_descCtrl, AppStrings.taskDescription, Icons.notes_rounded, maxLines: 3),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(child: _picker(Icons.calendar_today_rounded,
                  _selectedDate != null ? DateFormat('MMM dd, yyyy').format(_selectedDate!) : AppStrings.selectDate,
                  _pickDate, _selectedDate != null)),
                const SizedBox(width: 12),
                Expanded(child: _picker(Icons.access_time_rounded,
                  _selectedTime != null ? _selectedTime!.format(context) : AppStrings.selectTime,
                  _pickTime, _selectedTime != null)),
              ]),
              const SizedBox(height: 28),
              SizedBox(width: double.infinity, height: 54,
                child: ElevatedButton(onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold, foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.borderRadius))),
                  child: const Text(AppStrings.save, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)))),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String hint, IconData icon,
      {int maxLines = 1, String? Function(String?)? validator}) {
    return TextFormField(
      controller: c, validator: validator, maxLines: maxLines,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      cursorColor: AppColors.gold,
      decoration: InputDecoration(
        hintText: hint, hintStyle: TextStyle(color: AppColors.textMuted),
        prefixIcon: Padding(padding: const EdgeInsets.only(left: 12, right: 8),
          child: Icon(icon, color: AppColors.gold.withOpacity(0.7), size: 20)),
        prefixIconConstraints: const BoxConstraints(minWidth: 40),
        filled: true, fillColor: AppColors.card,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          borderSide: BorderSide(color: AppColors.gold.withOpacity(0.5))),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          borderSide: const BorderSide(color: AppColors.delete)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _picker(IconData icon, String label, VoidCallback onTap, bool sel) {
    return InkWell(
      onTap: onTap, borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusSmall),
          border: Border.all(color: sel ? AppColors.gold.withOpacity(0.4) : Colors.transparent)),
        child: Row(children: [
          Icon(icon, size: 18, color: sel ? AppColors.gold : AppColors.textMuted),
          const SizedBox(width: 8),
          Expanded(child: Text(label, overflow: TextOverflow.ellipsis,
            style: TextStyle(color: sel ? AppColors.textPrimary : AppColors.textMuted, fontSize: 13,
              fontWeight: sel ? FontWeight.w500 : FontWeight.normal))),
        ]),
      ),
    );
  }
}
