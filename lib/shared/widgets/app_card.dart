import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

/// Composant Card personnalisée TONTINI
/// Variantes : default, highlighted, danger
class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool highlighted;
  final bool danger;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.backgroundColor,
    this.highlighted = false,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    Color cardColor = backgroundColor ?? AppColors.background;
    
    if (highlighted) {
      cardColor = AppColors.primary.withOpacity(0.05);
    } else if (danger) {
      cardColor = AppColors.error.withOpacity(0.05);
    }

    final card = Container(
      padding: padding ?? const EdgeInsets.all(AppDimensions.elementMargin),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: highlighted
            ? Border.all(color: AppColors.primary.withOpacity(0.2), width: 1)
            : danger
                ? Border.all(color: AppColors.error.withOpacity(0.2), width: 1)
                : null,
      ),
      child: child,
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        child: card,
      );
    }

    return card;
  }
}
