import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('الإعدادات'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإعدادات العامة',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 18,
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Column(
                  children: [
                    _buildSettingItem(
                      Icons.notifications_outlined,
                      'تذكيرات المهام',
                      true,
                      (v) {},
                    ),
                    const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                    _buildSettingItem(
                      Icons.timer_outlined,
                      'إشعار انتهاء التركيز',
                      true,
                      (v) {},
                    ),
                    const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                    _buildSettingItem(
                      Icons.dark_mode_outlined,
                      'الوضع الداكن',
                      true,
                      (v) {},
                    ),
                    const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                    _buildSettingItem(
                      Icons.language,
                      'لغة التطبيق',
                      false,
                      (v) {},
                      trailing: const Text(
                        'العربية',
                        style: TextStyle(
                          color: AppTheme.primaryPurple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 24),

              Text(
                'حول التطبيق',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 18,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: AppTheme.primaryPurple),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ProFocus',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'الإصدار 1.0.0',
                            style: TextStyle(
                              color: AppTheme.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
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

  Widget _buildSettingItem(
    IconData icon,
    String label,
    bool hasSwitch,
    Function(bool)? onChanged, {
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.primaryPurple.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppTheme.primaryPurple, size: 22),
        ),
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
