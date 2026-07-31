import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../providers/task_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final total = taskProvider.totalCount;
        final completed = taskProvider.completedCount;
        final rate = total > 0 ? completed / total : 0.0;
        final weeklyStats = taskProvider.weeklyStats;

        return Scaffold(
          backgroundColor: AppTheme.bgDark,
          appBar: AppBar(
            title: const Text('الإحصائيات'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: RefreshIndicator(
              color: AppTheme.primaryPurple,
              backgroundColor: AppTheme.bgCard,
              onRefresh: () async => await taskProvider.loadTasks(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: total == 0
                    ? Center(
                        child: _buildEmptyState(
                          icon: Icons.bar_chart_outlined,
                          title: 'لا توجد إحصائيات',
                          subtitle: 'أكمل بعض المهام لرؤية تقدمك',
                        ),
                      ).animate().fadeIn()
                    : CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildSummaryCard(
                                        'إجمالي المهام',
                                        total.toString(),
                                        AppTheme.primaryPurple,
                                        Icons.assignment,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildSummaryCard(
                                        'المكتملة',
                                        completed.toString(),
                                        AppTheme.accentGreen,
                                        Icons.check_circle,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildSummaryCard(
                                        'النسبة',
                                        '${(rate * 100).toInt()}%',
                                        rate >= 0.7 ? AppTheme.accentGreen : rate >= 0.4 ? AppTheme.accentOrange : AppTheme.accentRed,
                                        Icons.trending_up,
                                      ),
                                    ),
                                  ],
                                ).animate().fadeIn(),

                                const SizedBox(height: 24),

                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppTheme.bgCard,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'تقدمك الأسبوعي',
                                        style: TextStyle(
                                          color: AppTheme.textPrimary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      SizedBox(
                                        height: 180,
                                        child: weeklyStats.isEmpty
                                            ? const Center(
                                                child: Text(
                                                  'لا توجد بيانات كافية',
                                                  style: TextStyle(color: AppTheme.textMuted),
                                                ),
                                              )
                                            : BarChart(
                                                BarChartData(
                                                  gridData: const FlGridData(show: false),
                                                  borderData: FlBorderData(show: false),
                                                  titlesData: FlTitlesData(
                                                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                                    bottomTitles: AxisTitles(
                                                      sideTitles: SideTitles(
                                                        showTitles: true,
                                                        getTitlesWidget: (value, meta) {
                                                          final keys = weeklyStats.keys.toList();
                                                          if (value.toInt() < keys.length) {
                                                            return Padding(
                                                              padding: const EdgeInsets.only(top: 8),
                                                              child: Text(
                                                                keys[value.toInt()],
                                                                style: const TextStyle(
                                                                  color: AppTheme.textMuted,
                                                                  fontSize: 10,
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                          return const SizedBox.shrink();
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  barGroups: weeklyStats.entries.toList().asMap().entries.map((entry) {
                                                    return BarChartGroupData(
                                                      x: entry.key,
                                                      barRods: [
                                                        BarChartRodData(
                                                          toY: entry.value.value.toDouble(),
                                                          color: entry.value.value > 0 ? AppTheme.primaryPurple : AppTheme.bgCardLight,
                                                          width: 14,
                                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                                        ),
                                                      ],
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                      ),
                                    ],
                                  ),
                                ).animate().fadeIn(delay: 100.ms),

                                const SizedBox(height: 24),

                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppTheme.bgCard,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'توزيع المهام',
                                        style: TextStyle(
                                          color: AppTheme.textPrimary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 130,
                                            height: 130,
                                            child: PieChart(
                                              PieChartData(
                                                sectionsSpace: 3,
                                                centerSpaceRadius: 35,
                                                sections: [
                                                  PieChartSectionData(
                                                    value: completed.toDouble(),
                                                    color: AppTheme.accentGreen,
                                                    radius: 28,
                                                    title: '',
                                                  ),
                                                  PieChartSectionData(
                                                    value: (total - completed).toDouble(),
                                                    color: AppTheme.bgCardLight,
                                                    radius: 28,
                                                    title: '',
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 28),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                _buildLegend('مكتملة', completed.toString(), AppTheme.accentGreen),
                                                const SizedBox(height: 12),
                                                _buildLegend('متبقية', (total - completed).toString(), AppTheme.bgCardLight),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ).animate().fadeIn(delay: 200.ms),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppTheme.primaryPurple.withOpacity(0.15),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(icon, color: AppTheme.primaryPurple, size: 36),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
