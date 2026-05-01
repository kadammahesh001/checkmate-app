import 'package:flutter/material.dart';

/// ─── App-wide color palette ─────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Core
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF111111);
  static const Color card = Color(0xFF1A1A1A);
  static const Color cardHover = Color(0xFF222222);

  // Gold accent palette
  static const Color gold = Color(0xFFFFD700);
  static const Color goldLight = Color(0xFFFFE44D);
  static const Color goldDark = Color(0xFFCCAA00);
  static const Color goldSubtle = Color(0x33FFD700); // 20% opacity

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color textMuted = Color(0xFF666666);

  // Status
  static const Color completed = Color(0xFF4CAF50);
  static const Color pending = Color(0xFFFF9800);
  static const Color delete = Color(0xFFEF5350);
  static const Color edit = Color(0xFF42A5F5);

  // Misc
  static const Color divider = Color(0xFF2A2A2A);
  static const Color shimmer = Color(0xFF333333);
}

/// ─── App-wide spacing & sizing ──────────────────────────────────────────────
class AppSizes {
  AppSizes._();

  static const double borderRadius = 16.0;
  static const double borderRadiusSmall = 12.0;
  static const double cardPadding = 16.0;
  static const double screenPadding = 20.0;
  static const double progressBarHeight = 12.0;
}

/// ─── App-wide strings ───────────────────────────────────────────────────────
class AppStrings {
  AppStrings._();

  static const String appName = 'CheckMate';
  static const String footerText = 'Made by Mahesh Kadam';
  static const String allCompleted = 'All Tasks Completed 🎉';
  static const String noTasks = 'No tasks yet!\nTap + to add your first task';
  static const String addTask = 'Add Task';
  static const String editTask = 'Edit Task';
  static const String taskTitle = 'Task Title';
  static const String taskDescription = 'Description (optional)';
  static const String selectDate = 'Select Date';
  static const String selectTime = 'Select Time';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String pending = 'Pending';
  static const String completed = 'Completed';
}

/// ─── Box shadows ────────────────────────────────────────────────────────────
class AppShadows {
  AppShadows._();

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: AppColors.gold.withOpacity(0.06),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.4),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> goldGlow = [
    BoxShadow(
      color: AppColors.gold.withOpacity(0.25),
      blurRadius: 20,
      spreadRadius: 2,
    ),
  ];
}
