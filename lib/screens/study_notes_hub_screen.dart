import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'study_notes_screen.dart';

class StudyNotesHubScreen extends StatelessWidget {
  const StudyNotesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'title': 'ملاحظات المذاكرة',
        'subtitle': 'دروس، ملخصات، مراجعات',
        'icon': Icons.school,
        'color': const Color(0xFFf5e6c8),
        'textColor': const Color(0xFF5c4a3a),
        'iconColor': const Color(0xFF8b7355),
        'type': 'study',
      },
      {
        'title': 'أفكار للمشروع',
        'subtitle': 'أفكار، خطط، مهام',
        'icon': Icons.lightbulb,
        'color': const Color(0xFF2d2d2d),
        'textColor': Colors.white,
        'iconColor': AppTheme.accentOrange,
        'type': 'ideas',
      },
      {
        'title': 'اقتباس أعجبني',
        'subtitle': 'حكم، مقولات، تحفيز',
        'icon': Icons.format_quote,
        'color': const Color(0xFF1a1a2e),
        'textColor': Colors.white,
        'iconColor': AppTheme.accentPink,
        'type': 'quotes',
      },
    ];

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('الملاحظات الخاصة'),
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
                'اختر نوع الملاحظة',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 15,
                ),
              ).animate().fadeIn(),
              const SizedBox(height: 20),
              ...categories.asMap().entries.map((entry) {
                final index = entry.key;
                final cat = entry.value;
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudyNotesScreen(
                          title: cat['title'] as String,
                          type: cat['type'] as String,
                          bgColor: cat['color'] as Color,
                          textColor: cat['textColor'] as Color,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: cat['color'] as Color,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: (cat['textColor'] as Color).withOpacity(0.1),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: (cat['iconColor'] as Color).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            cat['icon'] as IconData,
                            color: cat['iconColor'] as Color,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cat['title'] as String,
                                style: TextStyle(
                                  color: cat['textColor'] as Color,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                cat['subtitle'] as String,
                                style: TextStyle(
                                  color: (cat['textColor'] as Color).withOpacity(0.6),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_back_ios,
                          color: (cat['textColor'] as Color).withOpacity(0.4),
                          size: 16,
                          textDirection: TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: (index * 100).ms).slideX();
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
