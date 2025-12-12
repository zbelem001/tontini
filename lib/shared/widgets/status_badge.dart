import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Types de variantes de badges de statut
enum StatusBadgeVariant {
  success,
  warning,
  danger,
  neutral,
  info,
}

/// Composant badge de statut TONTINI
/// Pill shape avec dot coloré
class StatusBadge extends StatelessWidget {
  final String label;
  final StatusBadgeVariant variant;
  final bool showDot;

  const StatusBadge({
    super.key,
    required this.label,
    this.variant = StatusBadgeVariant.neutral,
    this.showDot = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getColors();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.smallMargin,
        vertical: AppDimensions.tinyMargin / 2,
      ),
      decoration: BoxDecoration(
        color: colors['background'],
        borderRadius: BorderRadius.circular(AppDimensions.chipRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: colors['dot'],
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppDimensions.tinyMargin / 2),
          ],
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: colors['text'],
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, Color> _getColors() {
    switch (variant) {
      case StatusBadgeVariant.success:
        return {
          'background': AppColors.success.withOpacity(0.1),
          'text': AppColors.successDark,
          'dot': AppColors.success,
        };
      case StatusBadgeVariant.warning:
        return {
          'background': AppColors.warning.withOpacity(0.1),
          'text': AppColors.secondaryDark,
          'dot': AppColors.warning,
        };
      case StatusBadgeVariant.danger:
        return {
          'background': AppColors.error.withOpacity(0.1),
          'text': AppColors.errorDark,
          'dot': AppColors.error,
        };
      case StatusBadgeVariant.info:
        return {
          'background': AppColors.info.withOpacity(0.1),
          'text': AppColors.primary,
          'dot': AppColors.info,
        };
      case StatusBadgeVariant.neutral:
      default:
        return {
          'background': AppColors.backgroundDark,
          'text': AppColors.textSecondary,
          'dot': AppColors.textTertiary,
        };
    }
  }
}
