import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// ─── Empty State Widget ─────────────────────────────────────────────────────
/// Shown when the task list is empty.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.card,
                border: Border.all(color: AppColors.gold.withOpacity(0.15)),
              ),
              child: Icon(Icons.checklist_rounded, size: 56,
                color: AppColors.gold.withOpacity(0.4)),
            ),
            const SizedBox(height: 28),
            const Text('No Tasks Yet',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Tap the + button to add\nyour first task',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.5)),
            const SizedBox(height: 24),
            // Animated arrow hint
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 10.0),
              duration: const Duration(milliseconds: 1200),
              builder: (context, value, child) => Transform.translate(
                offset: Offset(0, value), child: child),
              child: Icon(Icons.arrow_downward_rounded, size: 28,
                color: AppColors.gold.withOpacity(0.5)),
            ),
          ],
        ),
      ),
    );
  }
}
