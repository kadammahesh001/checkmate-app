import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../utils/constants.dart';

/// ─── Task Card ──────────────────────────────────────────────────────────────
/// Displays a single task with swipe-to-delete / swipe-to-edit actions.
class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final timeFormat = DateFormat('hh:mm a');

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.screenPadding,
        vertical: 6,
      ),
      child: Slidable(
        // ── Swipe LEFT → Delete ──
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => onDelete(),
              backgroundColor: AppColors.delete,
              foregroundColor: Colors.white,
              icon: Icons.delete_rounded,
              label: AppStrings.delete,
              borderRadius: BorderRadius.circular(AppSizes.borderRadius),
            ),
          ],
        ),
        // ── Swipe RIGHT → Edit ──
        startActionPane: ActionPane(
          motion: const DrawerMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => onEdit(),
              backgroundColor: AppColors.edit,
              foregroundColor: Colors.white,
              icon: Icons.edit_rounded,
              label: AppStrings.edit,
              borderRadius: BorderRadius.circular(AppSizes.borderRadius),
            ),
          ],
        ),
        // ── Card Body ──
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: task.isCompleted
                ? AppColors.card.withOpacity(0.6)
                : AppColors.card,
            borderRadius: BorderRadius.circular(AppSizes.borderRadius),
            border: Border.all(
              color: task.isCompleted
                  ? AppColors.completed.withOpacity(0.3)
                  : AppColors.gold.withOpacity(0.12),
              width: 1,
            ),
            boxShadow: task.isCompleted ? [] : AppShadows.cardShadow,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSizes.borderRadius),
              onTap: onToggle,
              splashColor: AppColors.goldSubtle,
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.cardPadding),
                child: Row(
                  children: [
                    // ── Checkbox ──
                    _buildCheckbox(),
                    const SizedBox(width: 14),
                    // ── Task info ──
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 300),
                            style: TextStyle(
                              color: task.isCompleted
                                  ? AppColors.textMuted
                                  : AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: AppColors.textMuted,
                            ),
                            child: Text(
                              task.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // Description
                          if (task.description != null &&
                              task.description!.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              task.description!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 13,
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: AppColors.textMuted,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          // Date & Time row
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today_rounded,
                                size: 13,
                                color: task.isCompleted
                                    ? AppColors.textMuted
                                    : AppColors.gold.withOpacity(0.7),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                dateFormat.format(task.dateTime),
                                style: TextStyle(
                                  color: task.isCompleted
                                      ? AppColors.textMuted
                                      : AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                Icons.access_time_rounded,
                                size: 13,
                                color: task.isCompleted
                                    ? AppColors.textMuted
                                    : AppColors.gold.withOpacity(0.7),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                timeFormat.format(task.dateTime),
                                style: TextStyle(
                                  color: task.isCompleted
                                      ? AppColors.textMuted
                                      : AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // ── Status badge ──
                    _buildStatusBadge(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color:
            task.isCompleted ? AppColors.completed : Colors.transparent,
        border: Border.all(
          color:
              task.isCompleted
                  ? AppColors.completed
                  : AppColors.gold.withOpacity(0.5),
          width: 2,
        ),
        boxShadow:
            task.isCompleted
                ? [
                  BoxShadow(
                    color: AppColors.completed.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ]
                : [],
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: task.isCompleted ? 1.0 : 0.0,
        child: const Icon(Icons.check_rounded, size: 16, color: Colors.white),
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: task.isCompleted
            ? AppColors.completed.withOpacity(0.15)
            : AppColors.pending.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        task.isCompleted ? AppStrings.completed : AppStrings.pending,
        style: TextStyle(
          color: task.isCompleted ? AppColors.completed : AppColors.pending,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
