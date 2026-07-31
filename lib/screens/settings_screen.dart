import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/settings_provider.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>();
    _nameController.text = settings.userName;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, child) {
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
              child: ListView(
                children: [
                  // Profile Section
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [AppTheme.primaryPurple, AppTheme.accentPink],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryPurple.withOpacity(0.3),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _nameController,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: InputDecoration(
                            hintText: 'اسمك',
                            hintStyle: const TextStyle(color: AppTheme.textMuted),
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.check, color: AppTheme.accentGreen),
                              onPressed: () {
                                settingsProvider.setUserName(_nameController.text);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('تم حفظ الاسم'),
                                    backgroundColor: AppTheme.accentGreen,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(),

                  const SizedBox(height: 24),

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
                          settingsProvider.taskReminders,
                          (v) => settingsProvider.setTaskReminders(v),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildSettingItem(
                          Icons.timer_outlined,
                          'إشعار انتهاء التركيز',
                          settingsProvider.focusNotifications,
                          (v) => settingsProvider.setFocusNotifications(v),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildSettingItem(
                          Icons.volume_up_outlined,
                          'صوت الإشعارات',
                          settingsProvider.soundEnabled,
                          (v) => settingsProvider.setSoundEnabled(v),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildSettingItem(
                          Icons.language,
                          'لغة التطبيق',
                          false,
                          null,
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
                    'إعدادات Pomodoro',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                    ),
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 16),

                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: Column(
                      children: [
                        _buildPomodoroSetting(
                          'مدة التركيز',
                          '${settingsProvider.pomodoroMinutes} دقيقة',
                          Icons.psychology,
                          () => _showDurationPicker(context, 'مدة التركيز', settingsProvider.pomodoroMinutes, (v) {
                            settingsProvider.setPomodoroMinutes(v);
                          }),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildPomodoroSetting(
                          'الراحة القصيرة',
                          '${settingsProvider.shortBreakMinutes} دقيقة',
                          Icons.coffee,
                          () => _showDurationPicker(context, 'الراحة القصيرة', settingsProvider.shortBreakMinutes, (v) {
                            settingsProvider.setShortBreakMinutes(v);
                          }),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildPomodoroSetting(
                          'الراحة الطويلة',
                          '${settingsProvider.longBreakMinutes} دقيقة',
                          Icons.bedtime,
                          () => _showDurationPicker(context, 'الراحة الطويلة', settingsProvider.longBreakMinutes, (v) {
                            settingsProvider.setLongBreakMinutes(v);
                          }),
                        ),
                        const Divider(color: AppTheme.bgCardLight, height: 1, indent: 16, endIndent: 16),
                        _buildPomodoroSetting(
                          'عدد الجلسات',
                          '${settingsProvider.sessionsCount}',
                          Icons.repeat,
                          () => _showDurationPicker(context, 'عدد الجلسات', settingsProvider.sessionsCount, (v) {
                            settingsProvider.setSessionsCount(v);
                          }, max: 8),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms),

                  const SizedBox(height: 24),

                  Text(
                    'حول التطبيق',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                    ),
                  ).animate().fadeIn(delay: 400.ms),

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
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 16),

                  GestureDetector(
                    onTap: () async {
                      await StorageService.clearAll();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تم مسح جميع البيانات'),
                            backgroundColor: AppTheme.accentRed,
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.accentRed.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.accentRed.withOpacity(0.2)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.delete_outline, color: AppTheme.accentRed),
                          SizedBox(width: 14),
                          Text(
                            'مسح جميع البيانات',
                            style: TextStyle(
                              color: AppTheme.accentRed,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String label,
    bool value,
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
        trailing: onChanged != null
            ? Switch(
                value: value,
                onChanged: onChanged,
                activeColor: AppTheme.primaryPurple,
                activeTrackColor: AppTheme.primaryPurple.withOpacity(0.3),
              )
            : trailing,
      ),
    );
  }

  Widget _buildPomodoroSetting(String label, String value, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppTheme.accentCyan.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppTheme.accentCyan, size: 22),
      ),
      title: Text(
        label,
        style: const TextStyle(
          color: AppTheme.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.primaryPurple,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_left, color: AppTheme.textMuted),
        ],
      ),
      onTap: onTap,
    );
  }

  void _showDurationPicker(BuildContext context, String title, int currentValue, Function(int) onChanged, {int max = 60}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.textMuted,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, color: AppTheme.textSecondary),
                        onPressed: currentValue > 1
                            ? () {
                                setState(() => currentValue--);
                              }
                            : null,
                      ),
                      Container(
                        width: 100,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppTheme.bgDark,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '$currentValue',
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, color: AppTheme.textSecondary),
                        onPressed: currentValue < max
                            ? () {
                                setState(() => currentValue++);
                              }
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: () {
                      onChanged(currentValue);
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryPurple, AppTheme.accentPink],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'حفظ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
