import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_card.dart';
import '../widgets/glowing_button.dart';

class FocusModeScreen extends StatelessWidget {
  const FocusModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sounds = [
      {'name': 'مطر', 'icon': Icons.water_drop, 'color': AppTheme.accentCyan, 'image': 'rain'},
      {'name': 'غابة', 'icon': Icons.forest, 'color': AppTheme.accentGreen, 'image': 'forest'},
      {'name': 'مقهى', 'icon': Icons.coffee, 'color': AppTheme.accentOrange, 'image': 'cafe'},
      {'name': 'موسيقى', 'icon': Icons.music_note, 'color': AppTheme.primaryPurple, 'image': 'music'},
    ];

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('وضع التركيز'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اختر الأجواء التي تساعدك على التركيز',
                style: Theme.of(context).textTheme.bodyMedium,
              ).animate().fadeIn(),

              const SizedBox(height: 20),

              // Sound Grid
              Row(
                children: sounds.map((sound) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: AppTheme.bgCard,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: (sound['color'] as Color).withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              sound['icon'] as IconData,
                              color: sound['color'] as Color,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              sound['name'] as String,
                              style: const TextStyle(
                                color: AppTheme.textPrimary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: (sounds.indexOf(sound) * 100).ms).scale(),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // Selected Sound Player
              CustomCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              colors: [AppTheme.accentCyan, AppTheme.primaryPurple],
                            ),
                          ),
                          child: const Icon(Icons.water_drop, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'أصوات المطر',
                                style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '5 ساعات',
                                style: TextStyle(
                                  color: AppTheme.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: AppTheme.textMuted),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Waveform visualization
                    Container(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppTheme.bgCardLight,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(30, (i) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            width: 3,
                            height: 10 + (i % 5) * 6.0,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryPurple.withOpacity(0.6 + (i % 3) * 0.15),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Slider(
                      value: 0.4,
                      onChanged: (v) {},
                      activeColor: AppTheme.primaryPurple,
                      inactiveColor: AppTheme.bgCardLight,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 500.ms),

              const Spacer(),

              GlowingButton(
                text: 'بدء التركيز الآن',
                icon: Icons.play_arrow,
                onPressed: () {},
              ).animate().fadeIn(delay: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}
