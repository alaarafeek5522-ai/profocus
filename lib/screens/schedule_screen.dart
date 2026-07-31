import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheduleItems = [
      {'time': '10:00', 'title': 'مراجعة الرياضيات', 'duration': '60 دقيقة', 'isDone': true, 'icon': Icons.calculate},
      {'time': '11:30', 'title': 'حل تمارين الفيزياء', 'duration': '60 دقيقة', 'isDone': true, 'icon': Icons.science},
      {'time': '01:30', 'title': 'استراحة وغداء', 'duration': '45 دقيقة', 'isDone': false, 'icon': Icons.restaurant, 'isBreak': true},
      {'time': '02:30', 'title': 'قراءة الفصل الثالث', 'duration': '60 دقيقة', 'isDone': false, 'icon': Icons.menu_book},
      {'time': '04:00', 'title': 'ملخص درس التاريخ', 'duration': '45 دقيقة', 'isDone': false, 'icon': Icons.history},
      {'time': '06:00', 'title': 'ممارسة الرياضة', 'duration': '30 دقيقة', 'isDone': false, 'icon': Icons.fitness_center},
    ];

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('خطة اليوم'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Date Header
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'الأربعاء، 29 مايو 2024',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildDayItem('27', 'اثنين', false),
                        _buildDayItem('28', 'ثلاثاء', false),
                        _buildDayItem('29', 'أربعاء', true),
                        _buildDayItem('30', 'خميس', false),
                        _buildDayItem('31', 'جمعة', false),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 16),

              // Motivation Banner
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: const NetworkImage('https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.55),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'لا تتوقف عندما تتعب.',
                      style: TextStyle(
                        color: AppTheme.accentOrange,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'توقف عندما تنتهي.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 20),

              // Timeline
              Expanded(
                child: ListView.builder(
                  itemCount: scheduleItems.length,
                  itemBuilder: (context, index) {
                    final item = scheduleItems[index];
                    return _buildTimelineItem(
                      item['time'] as String,
                      item['title'] as String,
                      item['duration'] as String,
                      item['isDone'] as bool,
                      item['icon'] as IconData,
                      index == scheduleItems.length - 1,
                      isBreak: item['isBreak'] as bool? ?? false,
                    ).animate().fadeIn(delay: (index * 100).ms).slideX();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primaryPurple, AppTheme.accentPink],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryPurple.withOpacity(0.4),
              blurRadius: 20,
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDayItem(String day, String label, bool isSelected) {
    return Container(
      width: 52,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isSelected
            ? null
            : Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        children: [
          Text(
            day,
            style: TextStyle(
              color: isSelected ? Colors.white : AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white.withOpacity(0.8) : AppTheme.textMuted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    String time,
    String title,
    String duration,
    bool isDone,
    IconData icon,
    bool isLast, {
    bool isBreak = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Time Column
        SizedBox(
          width: 50,
          child: Text(
            time,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // Timeline Line & Dot
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? AppTheme.accentGreen : (isBreak ? AppTheme.accentOrange : AppTheme.primaryPurple),
                border: Border.all(
                  color: AppTheme.bgDark,
                  width: 3,
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 70,
                color: isDone
                    ? AppTheme.accentGreen.withOpacity(0.3)
                    : AppTheme.bgCardLight,
              ),
          ],
        ),

        const SizedBox(width: 14),

        // Content
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isDone
                    ? AppTheme.accentGreen.withOpacity(0.2)
                    : (isBreak ? AppTheme.accentOrange.withOpacity(0.2) : Colors.white.withOpacity(0.05)),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: (isDone ? AppTheme.accentGreen : (isBreak ? AppTheme.accentOrange : AppTheme.primaryPurple)).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isDone ? AppTheme.accentGreen : (isBreak ? AppTheme.accentOrange : AppTheme.primaryPurple),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          decoration: isDone ? TextDecoration.lineThrough : null,
                          decorationColor: AppTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        duration,
                        style: const TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isDone)
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: AppTheme.accentGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check, color: Colors.white, size: 16),
                  )
                else
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.textMuted),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
