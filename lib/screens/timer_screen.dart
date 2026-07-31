import 'package:flutter/material.dart';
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
        if (timer.totalSeconds != (_selectedHours * 3600 + _selectedMinutes * 60) && timer.totalSeconds > 0) {
          _showPicker = false;
        }

        return Scaffold(
          backgroundColor: AppTheme.bgDark,
          appBar: AppBar(
            title: Text(timer.isRunning || !_showPicker ? 'جلسة ${timer.modeLabel}' : 'موقت التركيز'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              if (!timer.isRunning && !_showPicker)
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => _showTimerSettings(context, timer),
                ),
            ],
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

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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

        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _buildPresetChip('Pomodoro\n25 د', 0, 25),
            _buildPresetChip('تركيز\n45 د', 0, 45),
            _buildPresetChip('ساعة', 1, 0),
            _buildPresetChip('ساعتين', 2, 0),
            _buildPresetChip('30 د', 0, 30),
          ],
        ).animate().fadeIn(delay: 300.ms),

        const Spacer(),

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

  Widget _buildTimerView(TimerProvider timer) {
    final progress = timer.progress;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: timer.modeColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: timer.modeColor.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                timer.mode == TimerMode.focus ? Icons.psychology : Icons.coffee,
                color: timer.modeColor,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                timer.modeLabel,
                style: TextStyle(
                  color: timer.modeColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ).animate().fadeIn(),
        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(timer.totalSessions, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: index < timer.completedSessions
                    ? AppTheme.accentGreen
                    : index == timer.completedSessions && timer.isRunning
                        ? timer.modeColor
                        : AppTheme.bgCardLight,
                border: Border.all(
                  color: index < timer.completedSessions
                      ? AppTheme.accentGreen
                      : AppTheme.textMuted.withOpacity(0.3),
                ),
              ),
            );
          }),
        ).animate().fadeIn(delay: 100.ms),
        const SizedBox(height: 30),

        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    timer.modeColor.withOpacity(0.2),
                    timer.modeColor.withOpacity(0.0),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 280,
              height: 280,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: AppTheme.bgCardLight,
                valueColor: AlwaysStoppedAnimation(timer.modeColor),
              ),
            ),
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.bgCard,
                border: Border.all(
                  color: timer.modeColor.withOpacity(0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: timer.modeColor.withOpacity(0.15),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    timer.mode == TimerMode.focus ? Icons.psychology : Icons.coffee,
                    color: timer.modeColor,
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
                  gradient: LinearGradient(
                    colors: timer.isRunning
                        ? [AppTheme.accentOrange, AppTheme.accentPink]
                        : [AppTheme.primaryPurple, AppTheme.accentPink],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: timer.isRunning
                          ? AppTheme.accentOrange.withOpacity(0.4)
                          : AppTheme.primaryPurple.withOpacity(0.4),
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
              icon: Icons.skip_next,
              label: 'تخطي',
              onTap: () {
                if (timer.mode != TimerMode.focus) {
                  timer.skipBreak();
                } else {
                  timer.reset();
                  setState(() => _showPicker = true);
                }
              },
            ),
          ],
        ).animate().fadeIn(delay: 200.ms),

        const Spacer(),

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
                  color: AppTheme.accentCyan.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.lightbulb, color: AppTheme.accentCyan),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نصيحة',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'خذ راحة قصيرة بعد كل 25 دقيقة تركيز لتحافظ على إنتاجيتك',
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
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textSecondary,
            fontSize: 12,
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

  void _showTimerSettings(BuildContext context, TimerProvider timer) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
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
              const Text(
                'إعدادات المؤقت',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _buildSettingRow('مدة التركيز', '25 دقيقة'),
              _buildSettingRow('الراحة القصيرة', '5 دقائق'),
              _buildSettingRow('الراحة الطويلة', '15 دقيقة'),
              _buildSettingRow('عدد الجلسات', '4'),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pop(context),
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
                    'تم',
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
  }

  Widget _buildSettingRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 15,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.primaryPurple,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
