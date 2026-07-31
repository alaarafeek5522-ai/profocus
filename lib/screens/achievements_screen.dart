import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../providers/achievement_provider.dart';
import '../models/achievement_model.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AchievementProvider>(
      builder: (context, achProvider, child) {
        return Scaffold(
          backgroundColor: AppTheme.bgDark,
          appBar: AppBar(
            title: const Text('الإنجازات'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.accentOrange.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: AppTheme.accentOrange, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${achProvider.totalXP} XP',
                      style: const TextStyle(
                        color: AppTheme.accentOrange,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: RefreshIndicator(
              color: AppTheme.primaryPurple,
              backgroundColor: AppTheme.bgCard,
              onRefresh: () async => await achProvider.loadAchievements(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: achProvider.achievements.isEmpty
                    ? Center(
                        child: _buildEmptyState(
                          icon: Icons.emoji_events_outlined,
                          title: 'لا توجد إنجازات',
                          subtitle: 'أكمل مهامك وتحدياتك لكسب الإنجازات',
                        ),
                      ).animate().fadeIn()
                    : ListView.builder(
                        itemCount: achProvider.achievements.length,
                        itemBuilder: (context, index) {
                          final ach = achProvider.achievements[index];
                          return _buildAchievementItem(ach, index);
                        },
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
            color: AppTheme.accentOrange.withOpacity(0.15),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(icon, color: AppTheme.accentOrange, size: 36),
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

  Widget _buildAchievementItem(Achievement ach, int index) {
    final progress = ach.target > 0 ? ach.progress / ach.target : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ach.isCompleted
              ? AppTheme.accentGreen.withOpacity(0.2)
              : Colors.white.withOpacity(0.05),
        ),
        boxShadow: ach.isCompleted
            ? [
                BoxShadow(
                  color: AppTheme.accentGreen.withOpacity(0.1),
                  blurRadius: 10,
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: ach.isCompleted
                  ? AppTheme.accentGreen.withOpacity(0.15)
                  : AppTheme.bgCardLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              _getIcon(ach.icon),
              color: ach.isCompleted ? AppTheme.accentGreen : AppTheme.textMuted,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      ach.title,
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (ach.isCompleted) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.accentGreen.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'مكتمل',
                          style: TextStyle(
                            color: AppTheme.accentGreen,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  ach.description,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    backgroundColor: AppTheme.bgCardLight,
                    valueColor: AlwaysStoppedAnimation(
                      ach.isCompleted ? AppTheme.accentGreen : AppTheme.primaryPurple,
                    ),
                    minHeight: 7,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${ach.progress}/${ach.target}',
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      ach.reward,
                      style: TextStyle(
                        color: ach.isCompleted ? AppTheme.accentOrange : AppTheme.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (ach.isCompleted)
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppTheme.accentGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 18),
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
    ).animate().fadeIn(delay: (index * 100).ms).slideX();
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'emoji_events':
        return Icons.emoji_events;
      case 'menu_book':
        return Icons.menu_book;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'timer':
        return Icons.timer;
      case 'star':
        return Icons.star;
      default:
        return Icons.star;
    }
  }
}
