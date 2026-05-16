import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final notesController = TextEditingController();

  String? selectedCourse;
  String selectedPriority = 'Medium';
  DateTime? selectedDeadline;

  final List<String> courses = [
    'Pemrograman Mobile',
    'Penulisan Karya Ilmiah',
    'Basis Data',
    'Keamanan Informasi',
    'Analisis Sistem',
    'Machine Learning',
  ];

  Future<void> pickDeadline() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDeadline = pickedDate;
      });
    }
  }

  String formatDate(DateTime date) {
    final months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  void saveTask() {
    final title = titleController.text.trim();
    final notes = notesController.text.trim();

    if (title.isEmpty || selectedCourse == null || selectedDeadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul, mata kuliah, dan deadline wajib diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Provider.of<TaskProvider>(context, listen: false).addTask(
      title: title,
      course: selectedCourse!,
      deadline: formatDate(selectedDeadline!),
      priority: selectedPriority,
      notes: notes.isEmpty ? 'Tidak ada catatan tambahan.' : notes,
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deadlineText = selectedDeadline == null
        ? 'Pilih tanggal deadline'
        : formatDate(selectedDeadline!);

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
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
                      const Text(
                        'Informasi Tugas',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Tambahkan detail tugas kuliah kamu',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildTextField(
                        controller: titleController,
                        label: 'Task Title',
                        hint: 'Contoh: Complete Flutter Assignment',
                        icon: Icons.assignment,
                      ),
                      const SizedBox(height: 16),
                      _buildCourseDropdown(),
                      const SizedBox(height: 16),
                      _buildDeadlinePicker(deadlineText),
                      const SizedBox(height: 20),
                      const Text(
                        'Priority',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildPriorityChoices(),
                      const SizedBox(height: 20),
                      _buildNotesField(),
                      const SizedBox(height: 28),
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
                          onPressed: saveTask,
                          icon: const Icon(Icons.save),
                          label: const Text(
                            'Save Task',
                            style: TextStyle(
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
                'Add Task',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: const Color(0xff2563eb),
        ),
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: const Color(0xfff8fafc),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildCourseDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedCourse,
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.book,
          color: Color(0xff2563eb),
        ),
        labelText: 'Course / Category',
        filled: true,
        fillColor: const Color(0xfff8fafc),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
      hint: const Text('Select course or category'),
      items: courses.map((course) {
        return DropdownMenuItem(
          value: course,
          child: Text(course),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedCourse = value;
        });
      },
    );
  }

  Widget _buildDeadlinePicker(String deadlineText) {
    return InkWell(
      onTap: pickDeadline,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 17),
        decoration: BoxDecoration(
          color: const Color(0xfff8fafc),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month,
              color: Color(0xff2563eb),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                deadlineText,
                style: TextStyle(
                  fontSize: 15,
                  color: selectedDeadline == null
                      ? Colors.black54
                      : Colors.black87,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityChoices() {
    return Row(
      children: [
        _priorityButton('Low', const Color(0xff22c55e)),
        const SizedBox(width: 10),
        _priorityButton('Medium', const Color(0xfff59e0b)),
        const SizedBox(width: 10),
        _priorityButton('High', const Color(0xffef4444)),
      ],
    );
  }

  Widget _priorityButton(String priority, Color color) {
    final isSelected = selectedPriority == priority;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPriority = priority;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.15) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? color : Colors.grey.shade300,
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            priority,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotesField() {
    return TextField(
      controller: notesController,
      maxLines: 5,
      maxLength: 300,
      decoration: InputDecoration(
        labelText: 'Notes',
        hintText: 'Add notes or description',
        alignLabelWithHint: true,
        filled: true,
        fillColor: const Color(0xfff8fafc),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}