import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../theme/app_theme.dart';

class CircularProgress extends StatelessWidget {
  final double percent;
  final String centerText;
  final String subtitle;
  final double radius;
  final double lineWidth;

  const CircularProgress({
    super.key,
    required this.percent,
    required this.centerText,
    required this.subtitle,
    this.radius = 60,
    this.lineWidth = 8,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: lineWidth,
      percent: percent.clamp(0.0, 1.0),
      center: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            centerText,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      footer: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          subtitle,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 12,
          ),
        ),
      ),
      progressColor: AppTheme.primaryPurple,
      backgroundColor: AppTheme.bgCardLight,
      circularStrokeCap: CircularStrokeCap.round,
      animation: true,
      animationDuration: 1000,
    );
  }
}
