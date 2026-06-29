import 'task_status.dart';

class TaskModel {
  final int id;

  final String title;

  final String difficulty;

  final String startTime;

  final String endTime;

  final TaskStatus status;

  const TaskModel({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.startTime,
    required this.endTime,
    required this.status,
  });
}