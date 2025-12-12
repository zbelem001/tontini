import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// Tailles d'affichage de montants
enum AmountSize {
  small,
  medium,
  large,
}

/// Composant d'affichage de montants TONTINI
/// Formatage automatique avec séparateurs milliers et devise FCFA
class AmountDisplay extends StatelessWidget {
  final double amount;
  final AmountSize size;
  final Color? color;
  final bool showCurrency;
  final TextAlign textAlign;

  const AmountDisplay({
    super.key,
    required this.amount,
    this.size = AmountSize.medium,
    this.color,
    this.showCurrency = true,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    final formattedAmount = _formatAmount();
    final style = _getTextStyle();

    return Text(
      formattedAmount,
      style: style.copyWith(color: color ?? AppColors.secondary),
      textAlign: textAlign,
    );
  }

  String _formatAmount() {
    final formatter = NumberFormat('#,##0', 'fr_FR');
    final formatted = formatter.format(amount);
    return showCurrency ? '$formatted FCFA' : formatted;
  }

  TextStyle _getTextStyle() {
    switch (size) {
      case AmountSize.small:
        return AppTextStyles.amountSmall;
      case AmountSize.medium:
        return AppTextStyles.amountMedium;
      case AmountSize.large:
        return AppTextStyles.amountLarge;
    }
  }
}
