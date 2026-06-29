import '../models/task_model.dart';
import '../models/task_status.dart';

class HomeService {
  HomeService._();

  static List<TaskModel> getTodayTasks() {
    return const [
      TaskModel(
        id: 1,
        title: 'Two Sum',
        difficulty: 'Easy',
        startTime: '09:00',
        endTime: '09:45',
        status: TaskStatus.pending,
      ),
      TaskModel(
        id: 2,
        title: 'Binary Search',
        difficulty: 'Easy',
        startTime: '11:00',
        endTime: '11:30',
        status: TaskStatus.inProgress,
      ),
      TaskModel(
        id: 3,
        title: 'Merge Intervals',
        difficulty: 'Medium',
        startTime: '03:00',
        endTime: '03:45',
        status: TaskStatus.completed,
      ),
    ];
  }
}