class SubTask {
  final String title;
  bool isDone;

  SubTask({required this.title, this.isDone = false});
}

class TaskModel {
  final String id;
  final String title;
  final String course;
  final String deadline;
  final String priority;
  final String notes;
  bool isCompleted;
  final List<SubTask> subtasks;

  TaskModel({
    required this.id,
    required this.title,
    required this.course,
    required this.deadline,
    required this.priority,
    required this.notes,
    this.isCompleted = false,
    required this.subtasks,
  });

  int get completedSubtasks {
    return subtasks.where((subtask) => subtask.isDone).length;
  }

  double get progress {
    if (subtasks.isEmpty) return isCompleted ? 1.0 : 0.0;
    return completedSubtasks / subtasks.length;
  }

  int get progressPercent {
    return (progress * 100).round();
  }
}
