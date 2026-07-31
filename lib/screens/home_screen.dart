import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../providers/task_provider.dart';
import '../widgets/custom_card.dart';
import '../widgets/circular_progress.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final completed = taskProvider.completedCount;
        final total = taskProvider.totalCount;
        final rate = taskProvider.completionRate;

        return Scaffold(
          backgroundColor: AppTheme.bgDark,
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'مرحباً يوسف 👋',
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    fontSize: 22,
                                  ),
                                ).animate().fadeIn(duration: 500.ms).slideX(),
                                const SizedBox(height: 4),
                                Text(
                                  'كل يوم خطوة نحو أهدافك',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ).animate().fadeIn(delay: 200.ms),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppTheme.primaryPurple, width: 2),
                                image: const DecorationImage(
                                  image: NetworkImage('https://i.pravatar.cc/150?img=11'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Stats Row
                        Row(
                          children: [
                            Expanded(
                              child: CustomCard(
                                child: Column(
                                  children: [
                                    const Icon(Icons.emoji_events, color: AppTheme.accentOrange, size: 28),
                                    const SizedBox(height: 8),
                                    const Text(
                                      '12',
                                      style: TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'المستوى',
                                      style: TextStyle(
                                        color: AppTheme.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CustomCard(
                                child: Column(
                                  children: [
                                    const Icon(Icons.local_fire_department, color: AppTheme.accentOrange, size: 28),
                                    const SizedBox(height: 8),
                                    const Text(
                                      '28',
                                      style: TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'يوم متتالي',
                                      style: TextStyle(
                                        color: AppTheme.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CircularProgress(
                                percent: rate,
                                centerText: '${(rate * 100).toInt()}%',
                                subtitle: 'إنجاز اليوم',
                                radius: 45,
                                lineWidth: 6,
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 300.ms).slideY(),

                        const SizedBox(height: 20),

                        // Quote Card
                        CustomCard(
                          color: AppTheme.bgCard.withOpacity(0.8),
                          child: Row(
                            children: [
                              const Icon(Icons.format_quote, color: AppTheme.primaryPurple, size: 32),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'النجاح هو محصلة الجهود الصغيرة يومياً.',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: 400.ms),

                        const SizedBox(height: 24),

                        // Today's Tasks Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'مهام اليوم',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'عرض الكل',
                                style: TextStyle(color: AppTheme.primaryPurple),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Tasks List
                        ...taskProvider.todayTasks.map((task) {
                          return CustomCard(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => taskProvider.toggleTask(task.id),
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: task.isCompleted ? AppTheme.accentGreen : AppTheme.textMuted,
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
                                          color: AppTheme.textPrimary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                                          decorationColor: AppTheme.textMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        task.time,
                                        style: const TextStyle(
                                          color: AppTheme.textMuted,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryPurple.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    task.category,
                                    style: const TextStyle(
                                      color: AppTheme.primaryPurpleLight,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ).animate().fadeIn().slideX();
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
