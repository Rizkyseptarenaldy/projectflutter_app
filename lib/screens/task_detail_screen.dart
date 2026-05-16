import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class TaskDetailScreen extends StatelessWidget {
  final TaskModel task;

  const TaskDetailScreen({super.key, required this.task});

  Color getPriorityColor() {
    if (task.priority == 'High') return const Color(0xffef4444);
    if (task.priority == 'Medium') return const Color(0xfff59e0b);
    return const Color(0xff22c55e);
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final priorityColor = getPriorityColor();

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildTaskInfo(priorityColor),
                    const SizedBox(height: 18),
                    _buildProgressSection(),
                    const SizedBox(height: 18),
                    _buildSubtaskSection(taskProvider),
                    const SizedBox(height: 18),
                    _buildNotesSection(),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff2563eb),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: task.isCompleted
                            ? null
                            : () {
                                taskProvider.completeTask(task.id);
                              },
                        icon: const Icon(Icons.check_circle_outline),
                        label: Text(
                          task.isCompleted
                              ? 'Task Completed'
                              : 'Mark as Completed',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 16, 20, 18),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Detail Task',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const Icon(Icons.more_vert),
        ],
      ),
    );
  }

  Widget _buildTaskInfo(Color priorityColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            task.course,
            style: const TextStyle(
              color: Color(0xff2563eb),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            task.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            task.notes,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _infoBox(
                  title: 'Due Date',
                  value: task.deadline,
                  icon: Icons.calendar_month,
                  color: const Color(0xff2563eb),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoBox(
                  title: 'Priority',
                  value: task.priority,
                  icon: Icons.flag,
                  color: priorityColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoBox(
                  title: 'Status',
                  value: task.isCompleted ? 'Done' : 'Progress',
                  icon: Icons.task_alt,
                  color: task.isCompleted
                      ? const Color(0xff22c55e)
                      : const Color(0xfff59e0b),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoBox({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(color: Colors.black54, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Progress Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: task.progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(20),
                  backgroundColor: Colors.grey.shade200,
                  color: const Color(0xff2563eb),
                ),
              ),
              const SizedBox(width: 14),
              Text(
                '${task.progressPercent}%',
                style: const TextStyle(
                  color: Color(0xff2563eb),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubtaskSection(TaskProvider taskProvider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Subtasks (${task.completedSubtasks} of ${task.subtasks.length} completed)',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          ...List.generate(task.subtasks.length, (index) {
            final subtask = task.subtasks[index];

            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: subtask.isDone,
              activeColor: const Color(0xff2563eb),
              title: Text(
                subtask.title,
                style: TextStyle(
                  decoration: subtask.isDone
                      ? TextDecoration.lineThrough
                      : null,
                  color: subtask.isDone ? Colors.black45 : Colors.black87,
                ),
              ),
              onChanged: (_) {
                taskProvider.toggleSubtask(task.id, index);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNotesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Notes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            task.notes,
            style: const TextStyle(color: Colors.black54, height: 1.5),
          ),
        ],
      ),
    );
  }
}
