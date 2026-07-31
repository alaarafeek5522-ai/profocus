import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'stats_screen.dart';
import 'achievements_screen.dart';
import 'focus_mode_screen.dart';
import 'daily_quote_screen.dart';
import 'settings_screen.dart';
import 'study_notes_hub_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'icon': Icons.note_alt_rounded,
        'label': 'الملاحظات الخاصة',
        'subtitle': 'مذاكرة، أفكار، اقتباسات',
        'color': const Color(0xFFd4a853),
        'screen': const StudyNotesHubScreen()
      },
      {
        'icon': Icons.bar_chart_rounded,
        'label': 'الإحصائيات',
        'subtitle': 'تتبع تقدمك',
        'color': AppTheme.primaryPurple,
        'screen': const StatsScreen()
      },
      {
        'icon': Icons.emoji_events_rounded,
        'label': 'الإنجازات',
        'subtitle': 'تحدياتك',
        'color': AppTheme.accentOrange,
        'screen': const AchievementsScreen()
      },
      {
        'icon': Icons.music_note_rounded,
        'label': 'وضع التركيز',
        'subtitle': 'أصوات للتركيز',
        'color': AppTheme.accentCyan,
        'screen': const FocusModeScreen()
      },
      {
        'icon': Icons.format_quote_rounded,
        'label': 'تحفيز يومي',
        'subtitle': 'اقتباسات ملهمة',
        'color': AppTheme.accentPink,
        'screen': const DailyQuoteScreen()
      },
      {
        'icon': Icons.settings_rounded,
        'label': 'الإعدادات',
        'subtitle': 'تخصيص التطبيق',
        'color': AppTheme.textMuted,
        'screen': const SettingsScreen()
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0d0d0d),
        elevation: 0,
        title: const Text(
          'المزيد',
          style: TextStyle(
            color: Color(0xFFd4a853),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1a1a1a),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF2a2a2a)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: item['color'] as Color,
                      size: 24,
                    ),
                  ),
                  title: Text(
                    item['label'] as String,
                    style: const TextStyle(
                      color: Color(0xFFe0e0e0),
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    item['subtitle'] as String,
                    style: const TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 12,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_back_ios,
                    color: Color(0xFF888888),
                    size: 16,
                    textDirection: TextDirection.ltr,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => item['screen'] as Widget),
                    );
                  },
                ),
              ).animate().fadeIn(delay: (index * 80).ms).slideX();
            },
          ),
        ),
      ),
    );
  }
}
