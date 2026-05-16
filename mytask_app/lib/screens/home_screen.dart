import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum TaskFilter { all, pending, completed }

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  TaskFilter selectedFilter = TaskFilter.all;

  void openAddTask() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_buildHomePage(), const ProfileScreen()];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex == 0 ? 0 : 2,
        selectedItemColor: const Color(0xff2563eb),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            openAddTask();
          } else {
            setState(() {
              selectedIndex = index == 0 ? 0 : 1;
            });
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add Task',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: selectedIndex == 0
          ? FloatingActionButton(
              backgroundColor: const Color(0xff2563eb),
              foregroundColor: Colors.white,
              onPressed: openAddTask,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildHomePage() {
    final taskProvider = Provider.of<TaskProvider>(context);
    final tasks = taskProvider.tasks;

    final completedTasks = tasks.where((task) => task.isCompleted).length;
    final pendingTasks = tasks.where((task) => !task.isCompleted).length;

    final filteredTasks = tasks.where((task) {
      if (selectedFilter == TaskFilter.completed) {
        return task.isCompleted;
      } else if (selectedFilter == TaskFilter.pending) {
        return !task.isCompleted;
      }
      return true;
    }).toList();

    return SafeArea(
      child: Column(
        children: [
          _buildHeader(tasks.length, completedTasks, pendingTasks),
          _buildFilterButtons(),
          Expanded(
            child: filteredTasks.isEmpty
                ? _buildEmptyTask()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 90),
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      return TaskCard(task: filteredTasks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(int total, int completed, int pending) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff2563eb), Color(0xff60a5fa)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'MyTask App',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.notifications_none, color: Colors.white, size: 28),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Stay organized today ✨',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildStatCard(
                icon: Icons.assignment,
                title: 'Total Tasks',
                value: total.toString(),
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                icon: Icons.check_circle,
                title: 'Completed',
                value: completed.toString(),
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                icon: Icons.schedule,
                title: 'Pending',
                value: pending.toString(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.96),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xff2563eb), size: 26),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Row(
        children: [
          _filterButton('All', TaskFilter.all),
          const SizedBox(width: 10),
          _filterButton('Pending', TaskFilter.pending),
          const SizedBox(width: 10),
          _filterButton('Completed', TaskFilter.completed),
        ],
      ),
    );
  }

  Widget _filterButton(String text, TaskFilter filter) {
    final isSelected = selectedFilter == filter;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = filter;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xff2563eb) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyTask() {
    return const Center(
      child: Text(
        'Belum ada tugas.\nTekan tombol tambah untuk membuat tugas baru.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.black54, fontSize: 16),
      ),
    );
  }
}
