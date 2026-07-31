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

        return Scaffold(
          backgroundColor: const Color(0xFF0d0d0d),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0d0d0d),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Color(0xFFd4a853)),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'الملاحظة',
              style: TextStyle(
                color: Color(0xFFd4a853),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.push_pin_outlined, color: Color(0xFFd4a853)),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.lock_outline, color: Color(0xFFd4a853)),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Color(0xFFd4a853)),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: RefreshIndicator(
              color: const Color(0xFFd4a853),
              backgroundColor: const Color(0xFF1a1a1a),
              onRefresh: () async => await taskProvider.loadTasks(),
              child: Column(
                children: [
                  // Notebook Paper
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1a1a1a),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2a2a2a),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Title with fancy font style
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'خطة للمذاكرة',
                                    style: TextStyle(
                                      color: const Color(0xFFd4a853),
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Cairo',
                                      shadows: [
                                        Shadow(
                                          color: const Color(0xFFd4a853).withOpacity(0.3),
                                          blurRadius: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Underline
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              height: 2,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFFd4a853),
                                    const Color(0xFFd4a853).withOpacity(0.3),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 16),

                          // Tasks with lines
                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              itemCount: tasks.isEmpty ? 5 : tasks.length,
                              itemBuilder: (context, index) {
                                if (tasks.isEmpty) {
                                  return _buildEmptyLine();
                                }
                                final task = tasks[index];
                                return _buildTaskLine(task, index);
                              },
                            ),
                          ),

                          // Motivational Quote Cloud
                          if (tasks.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color(0xFFd4a853).withOpacity(0.4),
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                  color: const Color(0xFF1a1a1a),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'لا تستسلم',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: const Color(0xFFd4a853),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'أنت أقوى مما تتخيل',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: const Color(0xFFd4a853).withOpacity(0.8),
                                        fontSize: 16,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ).animate().fadeIn(delay: 500.ms),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom toolbar
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0d0d0d),
              border: Border(
                top: BorderSide(color: const Color(0xFF2a2a2a)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildToolbarButton(Icons.check_box_outline_blank, () {}),
                _buildToolbarButton(Icons.edit, () {}),
                _buildToolbarButton(Icons.brush, () {}),
                _buildToolbarButton(Icons.image, () {}),
                _buildColorDot(const Color(0xFFd4a853)),
                _buildColorDot(const Color(0xFF4a9b4a)),
                _buildColorDot(const Color(0xFF4a9bd4)),
                _buildColorDot(const Color(0xFFd44a9b)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyLine() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF2a2a2a).withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskLine(Task task, int index) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF2a2a2a).withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<TaskProvider>().toggleTask(task.id),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: task.isCompleted 
                      ? const Color(0xFF4a9b4a) 
                      : const Color(0xFF4a9bd4),
                  width: 2,
                ),
                color: task.isCompleted 
                    ? const Color(0xFF4a9b4a) 
                    : Colors.transparent,
              ),
              child: task.isCompleted
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              task.title,
              style: TextStyle(
                color: task.isCompleted 
                    ? const Color(0xFF4a9b4a) 
                    : const Color(0xFFe0e0e0),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                decoration: task.isCompleted 
                    ? TextDecoration.lineThrough 
                    : null,
                decorationColor: const Color(0xFF4a9b4a),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 100).ms);
  }

  Widget _buildToolbarButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF888888), size: 20),
      ),
    );
  }

  Widget _buildColorDot(Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
    );
  }
}
