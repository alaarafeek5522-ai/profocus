import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  String? _selectedSound;
  double _volume = 0.5;
  bool _isPlaying = false;

  final sounds = [
    {'name': 'مطر', 'icon': Icons.water_drop, 'color': AppTheme.accentCyan, 'emoji': '🌧️'},
    {'name': 'غابة', 'icon': Icons.forest, 'color': AppTheme.accentGreen, 'emoji': '🌲'},
    {'name': 'مقهى', 'icon': Icons.coffee, 'color': AppTheme.accentOrange, 'emoji': '☕'},
    {'name': 'موسيقى', 'icon': Icons.music_note, 'color': AppTheme.primaryPurple, 'emoji': '🎵'},
    {'name': 'بحر', 'icon': Icons.waves, 'color': AppTheme.accentCyan, 'emoji': '🌊'},
    {'name': 'رياح', 'icon': Icons.air, 'color': AppTheme.textSecondary, 'emoji': '💨'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: const Text('وضع التركيز'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اختر الأجواء التي تساعدك على التركيز',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 15,
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemCount: sounds.length,
                itemBuilder: (context, index) {
                  final sound = sounds[index];
                  final isSelected = _selectedSound == sound['name'] as String;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSound = sound['name'] as String;
                        _isPlaying = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (sound['color'] as Color).withOpacity(0.2)
                            : AppTheme.bgCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? (sound['color'] as Color)
                              : Colors.white.withOpacity(0.05),
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: (sound['color'] as Color).withOpacity(0.2),
                                  blurRadius: 15,
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            sound['emoji'] as String,
                            style: const TextStyle(fontSize: 32),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sound['name'] as String,
                            style: TextStyle(
                              color: isSelected
                                  ? sound['color'] as Color
                                  : AppTheme.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: (index * 80).ms).scale();
                },
              ),

              const SizedBox(height: 28),

              if (_selectedSound != null)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                colors: [AppTheme.accentCyan, AppTheme.primaryPurple],
                              ),
                            ),
                            child: const Icon(Icons.music_note, color: Colors.white),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'أصوات $_selectedSound',
                                  style: const TextStyle(
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const Text(
                                  'مشغل الآن',
                                  style: TextStyle(
                                    color: AppTheme.textMuted,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isPlaying = !_isPlaying;
                              });
                            },
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryPurple.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isPlaying ? Icons.pause : Icons.play_arrow,
                                color: AppTheme.primaryPurple,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedSound = null;
                                _isPlaying = false;
                              });
                            },
                            child: const Icon(Icons.close, color: AppTheme.textMuted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppTheme.bgCardLight,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(35, (i) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: 3,
                              height: 12 + (i % 7) * 5.0,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryPurple.withOpacity(
                                  _isPlaying ? 0.5 + (i % 4) * 0.12 : 0.2,
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          const Icon(Icons.volume_down, color: AppTheme.textMuted, size: 20),
                          Expanded(
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: AppTheme.primaryPurple,
                                inactiveTrackColor: AppTheme.bgCardLight,
                                thumbColor: AppTheme.primaryPurple,
                                overlayColor: AppTheme.primaryPurple.withOpacity(0.2),
                                trackHeight: 4,
                              ),
                              child: Slider(
                                value: _volume,
                                onChanged: (v) => setState(() => _volume = v),
                              ),
                            ),
                          ),
                          const Icon(Icons.volume_up, color: AppTheme.textMuted, size: 20),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 200.ms),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryPurple, AppTheme.accentPink],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryPurple.withOpacity(0.4),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow, color: Colors.white, size: 24),
                      SizedBox(width: 10),
                      Text(
                        'ابدأ التركيز الآن',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
