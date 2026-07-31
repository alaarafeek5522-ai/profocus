import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../providers/timer_provider.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _selectedHours = 0;
  int _selectedMinutes = 25;
  bool _showPicker = true;

  @override
  Widget build(BuildContext context) {
    return Consumer<TimerProvider>(
      builder: (context, timer, child) {
        // If timer is running or paused, show timer view
        if (timer.totalSeconds != (_selectedHours * 3600 + _selectedMinutes * 60) && timer.totalSeconds > 0) {
          _showPicker = false;
        }

        return Scaffold(
          backgroundColor: AppTheme.bgDark,
          appBar: AppBar(
            title: const Text('موقت التركيز'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _showPicker && !timer.isRunning && timer.seconds == timer.totalSeconds
                  ? _buildPickerView(timer)
                  : _buildTimerView(timer),
            ),
          ),
        );
      },
    );
  }

  // Time Picker View
  Widget _buildPickerView(TimerProvider timer) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Text(
          'حدد وقت التركيز',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(),
        const SizedBox(height: 8),
        Text(
          'اختر عدد الساعات والدقائق',
          style: Theme.of(context).textTheme.bodyMedium,
        ).animate().fadeIn(delay: 100.ms),
        const SizedBox(height: 40),

        // Time Pickers
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hours
            _buildTimeColumn(
              label: 'ساعات',
              value: _selectedHours,
              onIncrement: () => setState(() {
                if (_selectedHours < 23) _selectedHours++;
              }),
              onDecrement: () => setState(() {
                if (_selectedHours > 0) _selectedHours--;
              }),
            ),
            const SizedBox(width: 30),
            Text(
              ':',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 30),
            // Minutes
            _buildTimeColumn(
              label: 'دقائق',
              value: _selectedMinutes,
              onIncrement: () => setState(() {
                if (_selectedMinutes < 59) _selectedMinutes++;
              }),
              onDecrement: () => setState(() {
                if (_selectedMinutes > 0) _selectedMinutes--;
              }),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms).slideY(),

        const SizedBox(height: 50),

        // Quick Presets
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _buildPresetChip('25 دقيقة', 0, 25),
            _buildPresetChip('45 دقيقة', 0, 45),
            _buildPresetChip('1 ساعة', 1, 0),
            _buildPresetChip('2 ساعة', 2, 0),
            _buildPresetChip('30 دقيقة', 0, 30),
          ],
        ).animate().fadeIn(delay: 300.ms),

        const Spacer(),

        // Start Button
        GestureDetector(
          onTap: () {
            final totalSeconds = _selectedHours * 3600 + _selectedMinutes * 60;
            if (totalSeconds > 0) {
              timer.setDuration(totalSeconds ~/ 60);
              setState(() => _showPicker = false);
              timer.start();
            }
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
                Icon(Icons.play_arrow, color: Colors.white, size: 28),
                SizedBox(width: 10),
                Text(
                  'ابدأ التركيز',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(delay: 400.ms),
      ],
    );
  }

  // Timer Running View
  Widget _buildTimerView(TimerProvider timer) {
    final progress = timer.totalSeconds > 0 ? timer.seconds / timer.totalSeconds : 0.0;

    return Column(
      children: [
        // Timer Circle
        Stack(
          alignment: Alignment.center,
          children: [
            // Outer glow
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.primaryPurple.withOpacity(0.2),
                    AppTheme.primaryPurple.withOpacity(0.0),
                  ],
                ),
              ),
            ),
            // Progress ring
            SizedBox(
              width: 280,
              height: 280,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: AppTheme.bgCardLight,
                valueColor: const AlwaysStoppedAnimation(AppTheme.primaryPurple),
              ),
            ),
            // Inner circle
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.bgCard,
                border: Border.all(
                  color: AppTheme.primaryPurple.withOpacity(0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryPurple.withOpacity(0.15),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.psychology,
                    color: AppTheme.accentOrange,
                    size: 36,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    timer.timeString,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 52,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    timer.isRunning ? 'جاري التركيز...' : 'متوقف',
                    style: TextStyle(
                      color: timer.isRunning ? AppTheme.accentGreen : AppTheme.textMuted,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ).animate().scale(delay: 100.ms),

        const SizedBox(height: 40),

        // Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildControlButton(
              icon: Icons.refresh,
              label: 'إعادة',
              onTap: () {
                timer.reset();
                setState(() => _showPicker = true);
              },
            ),
            const SizedBox(width: 24),
            GestureDetector(
              onTap: () {
                if (timer.isRunning) {
                  timer.pause();
                } else {
                  timer.start();
                }
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryPurple, AppTheme.accentPink],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryPurple.withOpacity(0.4),
                      blurRadius: 25,
                    ),
                  ],
                ),
                child: Icon(
                  timer.isRunning ? Icons.pause : Icons.play_arrow,
                  color: Colors.white,
                  size: 36,
                ),
              ),
            ),
            const SizedBox(width: 24),
            _buildControlButton(
              icon: Icons.stop,
              label: 'إيقاف',
              onTap: () {
                timer.reset();
                setState(() => _showPicker = true);
              },
            ),
          ],
        ).animate().fadeIn(delay: 200.ms),

        const Spacer(),

        // Notification hint
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.notifications_active, color: AppTheme.accentGreen),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'إشعار عند الانتهاء',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'سيتم إشعارك عند انتهاء وقت التركيز',
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: true,
                onChanged: (v) {},
                activeColor: AppTheme.accentGreen,
              ),
            ],
          ),
        ).animate().fadeIn(delay: 300.ms),
      ],
    );
  }

  Widget _buildTimeColumn({
    required String label,
    required int value,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onIncrement,
          child: Container(
            width: 60,
            height: 50,
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.keyboard_arrow_up, color: AppTheme.textSecondary),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 90,
          height: 80,
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.primaryPurple.withOpacity(0.3)),
          ),
          alignment: Alignment.center,
          child: Text(
            value.toString().padLeft(2, '0'),
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: onDecrement,
          child: Container(
            width: 60,
            height: 50,
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.keyboard_arrow_down, color: AppTheme.textSecondary),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildPresetChip(String label, int hours, int minutes) {
    final isSelected = _selectedHours == hours && _selectedMinutes == minutes;
    return GestureDetector(
      onTap: () => setState(() {
        _selectedHours = hours;
        _selectedMinutes = minutes;
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryPurple : AppTheme.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppTheme.primaryPurple : Colors.white.withOpacity(0.08),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textSecondary,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Icon(icon, color: AppTheme.textSecondary, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
