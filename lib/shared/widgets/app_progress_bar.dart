import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

/// Composant barre de progression TONTINI
/// Avec pourcentage et couleurs dynamiques selon progression
class AppProgressBar extends StatelessWidget {
  final double percentage; // 0.0 à 1.0
  final double height;
  final bool showPercentage;
  final Color? color;

  const AppProgressBar({
    super.key,
    required this.percentage,
    this.height = 8.0,
    this.showPercentage = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final clampedPercentage = percentage.clamp(0.0, 1.0);
    final progressColor = color ?? _getProgressColor(clampedPercentage);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: LinearProgressIndicator(
            value: clampedPercentage,
            minHeight: height,
            backgroundColor: AppColors.backgroundDark,
            valueColor: AlwaysStoppedAnimation<Color>(progressColor),
          ),
        ),
        if (showPercentage) ...[
          const SizedBox(height: AppDimensions.tinyMargin / 2),
          Text(
            '${(clampedPercentage * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }

  Color _getProgressColor(double value) {
    if (value >= 0.75) return AppColors.success;
    if (value >= 0.50) return AppColors.info;
    if (value >= 0.25) return AppColors.warning;
    return AppColors.error;
  }
}
