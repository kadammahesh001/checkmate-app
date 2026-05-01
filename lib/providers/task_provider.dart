import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';

/// ─── Sort modes ─────────────────────────────────────────────────────────────
enum SortMode { dateAsc, dateDesc, createdAt }

/// ─── TaskProvider ───────────────────────────────────────────────────────────
/// Central state manager for all task operations.
/// Persists data to a Hive box and notifies listeners on every mutation.
class TaskProvider extends ChangeNotifier {
  static const String _boxName = 'tasks';
  late Box<Task> _taskBox;
  final Uuid _uuid = const Uuid();

  List<Task> _tasks = [];
  SortMode _sortMode = SortMode.dateAsc;
  bool _showCelebration = false;

  // ── Getters ──────────────────────────────────────────────────────────────
  List<Task> get tasks => _sortedTasks();
  List<Task> get pendingTasks => tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => tasks.where((t) => t.isCompleted).toList();
  SortMode get sortMode => _sortMode;
  bool get showCelebration => _showCelebration;

  int get totalCount => _tasks.length;
  int get completedCount => _tasks.where((t) => t.isCompleted).length;

  double get progressPercent {
    if (_tasks.isEmpty) return 0.0;
    return completedCount / totalCount;
  }

  bool get allCompleted => _tasks.isNotEmpty && completedCount == totalCount;

  // ── Initialization ───────────────────────────────────────────────────────
  Future<void> init() async {
    _taskBox = await Hive.openBox<Task>(_boxName);
    _tasks = _taskBox.values.toList();
    notifyListeners();
  }

  // ── Sorting ──────────────────────────────────────────────────────────────
  List<Task> _sortedTasks() {
    final sorted = List<Task>.from(_tasks);
    switch (_sortMode) {
      case SortMode.dateAsc:
        sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
        break;
      case SortMode.dateDesc:
        sorted.sort((a, b) => b.dateTime.compareTo(a.dateTime));
        break;
      case SortMode.createdAt:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
    // Keep pending tasks above completed ones
    sorted.sort((a, b) {
      if (a.isCompleted == b.isCompleted) return 0;
      return a.isCompleted ? 1 : -1;
    });
    return sorted;
  }

  void setSortMode(SortMode mode) {
    _sortMode = mode;
    notifyListeners();
  }

  // ── CRUD Operations ──────────────────────────────────────────────────────

  /// Add a new task.
  Future<void> addTask({
    required String title,
    String? description,
    required DateTime dateTime,
  }) async {
    final task = Task(
      id: _uuid.v4(),
      title: title,
      description: description,
      dateTime: dateTime,
    );
    await _taskBox.add(task);
    _tasks.add(task);
    notifyListeners();
  }

  /// Update an existing task.
  Future<void> updateTask({
    required String id,
    required String title,
    String? description,
    required DateTime dateTime,
  }) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final task = _tasks[index];
    task.title = title;
    task.description = description;
    task.dateTime = dateTime;
    await task.save();
    notifyListeners();
  }

  /// Toggle task completion status.
  Future<void> toggleComplete(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final task = _tasks[index];
    task.isCompleted = !task.isCompleted;
    await task.save();

    // Trigger celebration if all tasks are now completed
    if (allCompleted) {
      _showCelebration = true;
    }

    notifyListeners();
  }

  /// Delete a task.
  Future<void> deleteTask(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final task = _tasks[index];
    await task.delete();
    _tasks.removeAt(index);
    notifyListeners();
  }

  /// Dismiss the celebration overlay.
  void dismissCelebration() {
    _showCelebration = false;
    notifyListeners();
  }
}
