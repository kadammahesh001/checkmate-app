import 'package:hive/hive.dart';

/// ─── Task Model ─────────────────────────────────────────────────────────────
/// Represents a single to-do item persisted locally via Hive.
class Task extends HiveObject {
  String id;
  String title;
  String? description;
  DateTime dateTime;
  bool isCompleted;
  DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.dateTime,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Create a copy with optional field overrides.
  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dateTime,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// ─── Hive TypeAdapter (hand-written, no code-gen required) ──────────────────
class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final numFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (int i = 0; i < numFields; i++) {
      final key = reader.readByte();
      final value = reader.read();
      fields[key] = value;
    }
    return Task(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String?,
      dateTime: DateTime.fromMillisecondsSinceEpoch(fields[3] as int),
      isCompleted: fields[4] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(fields[5] as int),
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer.writeByte(6); // number of fields
    // 0 – id
    writer.writeByte(0);
    writer.write(obj.id);
    // 1 – title
    writer.writeByte(1);
    writer.write(obj.title);
    // 2 – description
    writer.writeByte(2);
    writer.write(obj.description);
    // 3 – dateTime (as epoch ms)
    writer.writeByte(3);
    writer.write(obj.dateTime.millisecondsSinceEpoch);
    // 4 – isCompleted
    writer.writeByte(4);
    writer.write(obj.isCompleted);
    // 5 – createdAt (as epoch ms)
    writer.writeByte(5);
    writer.write(obj.createdAt.millisecondsSinceEpoch);
  }
}
