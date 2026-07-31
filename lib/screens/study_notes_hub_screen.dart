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
        'title': 'ملاحظات دراسة',
        'subtitle': 'الفصل الثالث - فيزياء\nالحركة في خط\nمستقيم',
        'icon': Icons.menu_book,
        'color': const Color(0xFFd4a853),
        'bgColor': const Color(0xFFd4a853),
        'textColor': const Color(0xFF2a2a2a),
        'type': 'study',
      },
      {
        'title': 'أفكار للمشروع',
        'subtitle': 'تطبيق يساعد\nالطلاب على تنظيم\nوقتهم...',
        'icon': Icons.lightbulb,
        'color': const Color(0xFF4a9b4a),
        'bgColor': const Color(0xFF1a2a1a),
        'textColor': Colors.white,
        'type': 'ideas',
      },
      {
        'title': 'مهام اليوم',
        'subtitle': 'إنهاء تصميم\nمراجعة الأكواد\nاختبار التطبيق',
        'icon': Icons.checklist,
        'color': const Color(0xFF4a9b4a),
        'bgColor': const Color(0xFF1a2a1a),
        'textColor': Colors.white,
        'type': 'tasks',
      },
      {
        'title': 'اقتباس أعجبني',
        'subtitle': 'النجاح هو مجموع\nالجهود الصغيرة\nالمتكررة يومياً.',
        'icon': Icons.format_quote,
        'color': const Color(0xFF9b4ad4),
        'bgColor': const Color(0xFF1a1a2a),
        'textColor': Colors.white,
        'type': 'quotes',
      },
    ];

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
          'الملاحظات',
          style: TextStyle(
            color: Color(0xFFd4a853),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFFd4a853)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Color(0xFFd4a853)),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1a1a1a),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: const Color(0xFF888888), size: 20),
                    const SizedBox(width: 12),
                    Text(
                      'بحث في الملاحظات...',
                      style: TextStyle(
                        color: const Color(0xFF888888),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // View toggle
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1a1a1a),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.grid_view, color: const Color(0xFF888888), size: 20),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1a1a1a),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.list, color: const Color(0xFF888888), size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StudyNotesScreen(
                              title: cat['title'] as String,
                              type: cat['type'] as String,
                              bgColor: cat['bgColor'] as Color,
                              textColor: cat['textColor'] as Color,
                              accentColor: cat['color'] as Color,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cat['bgColor'] as Color,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  cat['icon'] as IconData,
                                  color: cat['color'] as Color,
                                  size: 20,
                                ),
                                const Spacer(),
                                if (index == 0)
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2a2a2a).withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Icon(
                                      Icons.menu_book,
                                      color: cat['color'] as Color,
                                      size: 14,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              cat['title'] as String,
                              style: TextStyle(
                                color: cat['textColor'] as Color,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Text(
                                cat['subtitle'] as String,
                                style: TextStyle(
                                  color: (cat['textColor'] as Color).withOpacity(0.7),
                                  fontSize: 12,
                                  height: 1.5,
                                ),
                              ),
                            ),
                            Text(
                              'أمس',
                              style: TextStyle(
                                color: (cat['textColor'] as Color).withOpacity(0.5),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: (index * 100).ms).scale();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFd4a853),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFd4a853).withOpacity(0.3),
              blurRadius: 15,
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Color(0xFF2a2a2a)),
      ),
    );
  }
}
