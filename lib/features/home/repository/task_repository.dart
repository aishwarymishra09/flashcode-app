import '../models/task_model.dart';
import '../services/home_service.dart';

class TaskRepository {
  TaskRepository._();

  static Future<List<TaskModel>> getTodayTasks() async {
    return HomeService.getTodayTasks();
  }
}