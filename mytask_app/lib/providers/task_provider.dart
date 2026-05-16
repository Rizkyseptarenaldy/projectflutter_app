import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  void addTask({
    required String title,
    required String course,
    required String deadline,
    required String priority,
    required String notes,
  }) {
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      course: course,
      deadline: deadline,
      priority: priority,
      notes: notes,
      subtasks: [
        SubTask(title: 'Memahami instruksi tugas'),
        SubTask(title: 'Mengerjakan bagian utama'),
        SubTask(title: 'Mengecek dan mengumpulkan tugas'),
      ],
    );

    _tasks.add(newTask);
    notifyListeners();
  }

  void completeTask(String id) {
    final task = _tasks.firstWhere((task) => task.id == id);

    task.isCompleted = true;

    for (var subtask in task.subtasks) {
      subtask.isDone = true;
    }

    notifyListeners();
  }

  void toggleSubtask(String taskId, int subtaskIndex) {
    final task = _tasks.firstWhere((task) => task.id == taskId);

    task.subtasks[subtaskIndex].isDone = !task.subtasks[subtaskIndex].isDone;

    final allDone = task.subtasks.every((subtask) => subtask.isDone);
    task.isCompleted = allDone;

    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}
