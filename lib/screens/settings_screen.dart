import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('الإعدادات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories Grid
              Text(
                'التصنيفات',
                style: Theme.of(context).textTheme.titleLarge,
              ).animate().fadeIn(),

              const SizedBox(height: 16),

              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [
                  _buildCategoryCard('دراسة', Icons.school, AppTheme.primaryPurple, 12),
                  _buildCategoryCard('أفكار', Icons.lightbulb, AppTheme.accentPink, 8),
                  _buildCategoryCard('مشاريع', Icons.rocket_launch, AppTheme.accentOrange, 6),
                  _buildCategoryCard('اقتباسات', Icons.format_quote, AppTheme.accentCyan, 10),
                  _buildCategoryCard('كتب', Icons.menu_book, AppTheme.accentGreen, 7),
                  _buildCategoryCard('أخرى', Icons.more_horiz, AppTheme.textMuted, 4),
                ],
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 24),

              // Settings List
              Text(
                'الإعدادات السريعة',
                style: Theme.of(context).textTheme.titleLarge,
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              CustomCard(
                child: Column(
                  children: [
                    _buildSettingItem(
                      Icons.notifications_outlined,
                      'تذكيرات المهام',
                      true,
                      (v) {},
                    ),
                    const Divider(color: AppTheme.bgCardLight, height: 1),
                    _buildSettingItem(
                      Icons.dark_mode_outlined,
                      'الوضع الذكي',
                      true,
                      (v) {},
                    ),
                    const Divider(color: AppTheme.bgCardLight, height: 1),
                    _buildSettingItem(
                      Icons.language,
                      'لغة التطبيق',
                      false,
                      (v) {},
                      trailing: const Text(
                        'العربية',
                        style: TextStyle(color: AppTheme.primaryPurple),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(String label, IconData icon, Color color, int count) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '$count ملاحظات',
            style: const TextStyle(
              color: AppTheme.textMuted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String label,
    bool hasSwitch,
    Function(bool)? onChanged, {
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryPurple, size: 24),
        title: Text(
          label,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: hasSwitch
            ? Switch(
                value: true,
                onChanged: onChanged,
                activeColor: AppTheme.primaryPurple,
                activeTrackColor: AppTheme.primaryPurple.withOpacity(0.3),
              )
            : trailing,
      ),
    );
  }
}
