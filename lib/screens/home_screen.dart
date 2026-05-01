import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../utils/constants.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/celebration_overlay.dart';
import '../widgets/empty_state.dart';
import '../widgets/progress_bar.dart';
import '../widgets/task_card.dart';

/// ─── Home Screen ────────────────────────────────────────────────────────────
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAddTask(BuildContext context, {String? editId}) {
    final provider = context.read<TaskProvider>();
    final existing = editId != null
        ? provider.tasks.firstWhere((t) => t.id == editId)
        : null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddTaskDialog(existingTask: existing),
    ).then((result) {
      if (result == null) return;
      final data = result as Map<String, dynamic>;
      if (editId != null) {
        provider.updateTask(
          id: editId,
          title: data['title'],
          description: data['description'],
          dateTime: data['dateTime'],
        );
      } else {
        provider.addTask(
          title: data['title'],
          description: data['description'],
          dateTime: data['dateTime'],
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, String taskId, String title) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Task',
          style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
        content: Text('Delete "$title"?',
          style: const TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textMuted)),
          ),
          TextButton(
            onPressed: () {
              context.read<TaskProvider>().deleteTask(taskId);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: AppColors.delete)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              // ── Main content ──
              SafeArea(
                child: Column(
                  children: [
                    // App Bar
                    _buildAppBar(context, provider),
                    // Content
                    Expanded(
                      child: provider.tasks.isEmpty
                          ? const EmptyState()
                          : _buildTaskList(context, provider),
                    ),
                    // Footer
                    _buildFooter(),
                  ],
                ),
              ),
              // ── Celebration overlay ──
              if (provider.showCelebration)
                CelebrationOverlay(onDismiss: provider.dismissCelebration),
            ],
          ),
          // ── FAB ──
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddTask(context),
            backgroundColor: AppColors.gold,
            foregroundColor: Colors.black,
            elevation: 8,
            child: const Icon(Icons.add_rounded, size: 30),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context, TaskProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 16, 8, 0),
      child: Row(
        children: [
          // Logo icon
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: AppColors.goldSubtle,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.check_rounded, color: AppColors.gold, size: 24),
          ),
          const SizedBox(width: 12),
          // App name
          const Text(AppStrings.appName,
            style: TextStyle(color: AppColors.gold, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const Spacer(),
          // Sort button
          PopupMenuButton<SortMode>(
            icon: Icon(Icons.sort_rounded, color: AppColors.textSecondary),
            color: AppColors.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            onSelected: provider.setSortMode,
            itemBuilder: (_) => [
              _sortItem(SortMode.dateAsc, 'Date ↑ (Earliest)', provider.sortMode),
              _sortItem(SortMode.dateDesc, 'Date ↓ (Latest)', provider.sortMode),
              _sortItem(SortMode.createdAt, 'Recently Added', provider.sortMode),
            ],
          ),
        ],
      ),
    );
  }

  PopupMenuItem<SortMode> _sortItem(SortMode mode, String label, SortMode current) {
    return PopupMenuItem(
      value: mode,
      child: Row(
        children: [
          if (current == mode) ...[
            const Icon(Icons.check, size: 16, color: AppColors.gold),
            const SizedBox(width: 8),
          ],
          Text(label, style: TextStyle(
            color: current == mode ? AppColors.gold : AppColors.textPrimary, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildTaskList(BuildContext context, TaskProvider provider) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100),
      physics: const BouncingScrollPhysics(),
      children: [
        // Progress bar
        if (provider.totalCount > 0)
          CheckMateProgressBar(
            progress: provider.progressPercent,
            completed: provider.completedCount,
            total: provider.totalCount,
          ),
        const SizedBox(height: 8),
        // Task cards
        ...provider.tasks.map((task) => TaskCard(
          key: ValueKey(task.id),
          task: task,
          onToggle: () => provider.toggleComplete(task.id),
          onDelete: () => _confirmDelete(context, task.id, task.title),
          onEdit: () => _showAddTask(context, editId: task.id),
        )),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: const Text(
        AppStrings.footerText,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.textMuted, fontSize: 12, letterSpacing: 0.5),
      ),
    );
  }
}
