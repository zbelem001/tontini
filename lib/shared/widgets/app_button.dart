import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Types de variantes de boutons
enum ButtonVariant {
  primary,
  secondary,
  outline,
  danger,
  text,
}

/// Composant bouton personnalisé TONTINI
/// Supporte plusieurs variantes et états (loading, disabled)
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final bool isLoading;
  final IconData? leftIcon;
  final IconData? rightIcon;
  final double? width;
  final double? height;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.leftIcon,
    this.rightIcon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final buttonHeight = height ?? AppDimensions.buttonHeight;
    final buttonWidth = width ?? double.infinity;

    if (variant == ButtonVariant.text) {
      return TextButton(
        onPressed: isLoading ? null : onPressed,
        child: _buildContent(),
      );
    }

    if (variant == ButtonVariant.outline) {
      return SizedBox(
        width: buttonWidth,
        height: buttonHeight,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: _getOutlineButtonStyle(),
          child: _buildContent(),
        ),
      );
    }

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: _getElevatedButtonStyle(),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leftIcon != null) ...[
          Icon(leftIcon, size: AppDimensions.iconSizeMedium),
          const SizedBox(width: AppDimensions.tinyMargin),
        ],
        Text(text),
        if (rightIcon != null) ...[
          const SizedBox(width: AppDimensions.tinyMargin),
          Icon(rightIcon, size: AppDimensions.iconSizeMedium),
        ],
      ],
    );
  }

  ButtonStyle _getElevatedButtonStyle() {
    Color backgroundColor;
    Color foregroundColor = Colors.white;

    switch (variant) {
      case ButtonVariant.primary:
        backgroundColor = AppColors.primary;
        break;
      case ButtonVariant.secondary:
        backgroundColor = AppColors.secondary;
        break;
      case ButtonVariant.danger:
        backgroundColor = AppColors.error;
        break;
      default:
        backgroundColor = AppColors.primary;
    }

    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
      ),
      textStyle: AppTextStyles.buttonLarge,
    );
  }

  ButtonStyle _getOutlineButtonStyle() {
    Color borderColor;
    Color foregroundColor;

    switch (variant) {
      case ButtonVariant.danger:
        borderColor = AppColors.error;
        foregroundColor = AppColors.error;
        break;
      default:
        borderColor = AppColors.primary;
        foregroundColor = AppColors.primary;
    }

    return OutlinedButton.styleFrom(
      foregroundColor: foregroundColor,
      side: BorderSide(color: borderColor, width: 1.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
      ),
      textStyle: AppTextStyles.buttonLarge.copyWith(color: foregroundColor),
    );
  }
}
