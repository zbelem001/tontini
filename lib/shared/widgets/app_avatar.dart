import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Tailles d'avatar disponibles
enum AvatarSize {
  xs,
  sm,
  md,
  lg,
  xl,
}

/// Composant Avatar TONTINI
/// Circulaire avec fallback initiales, badge online optionnel
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final AvatarSize size;
  final bool showOnlineBadge;
  final Color? backgroundColor;

  const AppAvatar({
    super.key,
    this.imageUrl,
    required this.name,
    this.size = AvatarSize.md,
    this.showOnlineBadge = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final dimension = _getDimension();
    final fontSize = _getFontSize();

    return Stack(
      children: [
        Container(
          width: dimension,
          height: dimension,
          decoration: BoxDecoration(
            color: backgroundColor ?? _getBackgroundColor(),
            shape: BoxShape.circle,
            image: imageUrl != null
                ? DecorationImage(
                    image: NetworkImage(imageUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: imageUrl == null
              ? Center(
                  child: Text(
                    _getInitials(),
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: fontSize,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : null,
        ),
        if (showOnlineBadge)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: dimension * 0.25,
              height: dimension * 0.25,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.background,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }

  double _getDimension() {
    switch (size) {
      case AvatarSize.xs:
        return AppDimensions.avatarXS;
      case AvatarSize.sm:
        return AppDimensions.avatarSM;
      case AvatarSize.md:
        return AppDimensions.avatarMD;
      case AvatarSize.lg:
        return AppDimensions.avatarLG;
      case AvatarSize.xl:
        return AppDimensions.avatarXL;
    }
  }

  double _getFontSize() {
    switch (size) {
      case AvatarSize.xs:
        return 10;
      case AvatarSize.sm:
        return 12;
      case AvatarSize.md:
        return 14;
      case AvatarSize.lg:
        return 20;
      case AvatarSize.xl:
        return 28;
    }
  }

  String _getInitials() {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  Color _getBackgroundColor() {
    // Génère une couleur basée sur le nom pour cohérence
    final hash = name.hashCode;
    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.success,
      AppColors.info,
      const Color(0xFF8B5CF6),
      const Color(0xFFEC4899),
    ];
    return colors[hash % colors.length];
  }
}
