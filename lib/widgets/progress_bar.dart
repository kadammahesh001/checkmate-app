import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// ─── Animated Progress Bar ──────────────────────────────────────────────────
/// Shows a horizontal bar with smooth animation and percentage label.
class CheckMateProgressBar extends StatelessWidget {
  final double progress; // 0.0 – 1.0
  final int completed;
  final int total;

  const CheckMateProgressBar({
    super.key,
    required this.progress,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSizes.screenPadding,
        vertical: 8,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        border: Border.all(color: AppColors.gold.withOpacity(0.15)),
        boxShadow: AppShadows.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Progress',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.goldSubtle,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$completed / $total tasks',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar track
          Stack(
            children: [
              // Background track
              Container(
                height: AppSizes.progressBarHeight,
                decoration: BoxDecoration(
                  color: AppColors.shimmer,
                  borderRadius: BorderRadius.circular(
                    AppSizes.progressBarHeight / 2,
                  ),
                ),
              ),
              // Animated fill
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOutCubic,
                height: AppSizes.progressBarHeight,
                width:
                    MediaQuery.of(context).size.width *
                    0.78 *
                    progress.clamp(0.0, 1.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppSizes.progressBarHeight / 2,
                  ),
                  gradient: LinearGradient(
                    colors: [AppColors.goldDark, AppColors.gold, AppColors.goldLight],
                  ),
                  boxShadow:
                      progress > 0
                          ? [
                            BoxShadow(
                              color: AppColors.gold.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                          : [],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Percentage text
          Align(
            alignment: Alignment.centerRight,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                '$percent%',
                key: ValueKey<int>(percent),
                style: TextStyle(
                  color:
                      progress >= 1.0
                          ? AppColors.completed
                          : AppColors.gold,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
