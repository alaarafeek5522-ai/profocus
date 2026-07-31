import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../providers/task_provider.dart';
import '../models/task_model.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  DateTime _selectedDate = DateTime.now();

  List<DateTime> get _weekDays {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));
    return List.generate(7, (i) => startOfWeek.add(Duration(days: i)));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final tasks = taskProvider.tasks;
        final completed = taskProvider.completedCount;
        final total = taskProvider.totalCount;
        final rate = total > 0 ? completed / total : 0.0;

        return Scaffold(
          backgroundColor: const Color(0xFF1a1a2e),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1a1a2e),
            title: const Text('خطة اليوم'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: AppTheme.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: RefreshIndicator(
              color: AppTheme.primaryPurple,
              backgroundColor: AppTheme.bgCard,
              onRefresh: () async => await taskProvider.loadTasks(),
              child: Column(
                children: [
                  // Date Header
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16213e),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: _weekDays.map((day) {
                        final isSelected = day.day == _selectedDate.day &&
                            day.month == _selectedDate.month;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedDate = day),
                          child: Column(
                            children: [
                              Text(
                                DateFormat('E', 'ar').format(day),
                                style: TextStyle(
                                  color: isSelected ? AppTheme.accentOrange : AppTheme.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: isSelected ? AppTheme.accentOrange : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${day.day}',
                                  style: TextStyle(
                                    color: isSelected ? Colors.black : AppTheme.textPrimary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // Notebook Paper Style Task List
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFf5e6c8),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Notebook Header
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Color(0xFFe8d5a3),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.book, color: Color(0xFF8b7355)),
                                const SizedBox(width: 8),
                                Text(
                                  'خطة للمذاكرة',
                                  style: TextStyle(
                                    color: const Color(0xFF5c4a3a),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF8b7355).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '$completed/$total',
                                    style: const TextStyle(
                                      color: Color(0xFF5c4a3a),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Tasks with lines
                          Expanded(
                            child: tasks.isEmpty
                                ? Center(
                                    child: Text(
                                      'لا توجد مهام\nأضف مهامك الأولى',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: const Color(0xFF8b7355).withOpacity(0.5),
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: tasks.length,
                                    itemBuilder: (context, index) {
                                      final task = tasks[index];
                                      return _buildNotebookTask(task, index);
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotebookTask(Task task, int index) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFd4c4a0).withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => context.read<TaskProvider>().toggleTask(task.id),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: task.isCompleted ? AppTheme.accentGreen : const Color(0xFF8b7355),
                    width: 2,
                  ),
                  color: task.isCompleted ? AppTheme.accentGreen : Colors.transparent,
                ),
                child: task.isCompleted
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      color: const Color(0xFF5c4a3a),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                      decorationColor: const Color(0xFF8b7355),
                    ),
                  ),
                  if (task.time != 'غير محدد')
                    Text(
                      task.time,
                      style: TextStyle(
                        color: const Color(0xFF8b7355).withOpacity(0.7),
                        fontSize: 11,
                      ),
                    ),
                ],
              ),
            ),
            if (task.isCompleted)
              const Icon(Icons.check_circle, color: AppTheme.accentGreen, size: 20),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 50).ms);
  }
}
