import 'package:flutter/material.dart';

/// Palette de couleurs de l'application TONTINI
/// Conforme aux specs du design system
class AppColors {
  // Couleurs primaires
  static const Color primary = Color(0xFF1E40AF); // Bleu profond confiance
  static const Color primaryLight = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1E3A8A);
  
  // Couleurs secondaires
  static const Color secondary = Color(0xFFF59E0B); // Or/Ambre chaleureux
  static const Color secondaryLight = Color(0xFFFBBF24);
  static const Color secondaryDark = Color(0xFFD97706);
  
  // Couleurs tertiaires
  static const Color success = Color(0xFF10B981); // Vert émeraude
  static const Color successLight = Color(0xFF34D399);
  static const Color successDark = Color(0xFF059669);
  
  // Couleurs d'alerte
  static const Color error = Color(0xFFEF4444); // Rouge corail doux
  static const Color errorLight = Color(0xFFF87171);
  static const Color errorDark = Color(0xFFDC2626);
  
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
  
  // Neutrals (Gris moderne)
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color backgroundDark = Color(0xFFF3F4F6);
  
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color borderDark = Color(0xFFD1D5DB);
  
  // Couleurs de statut
  static const Color statusOnTime = success;
  static const Color statusLate = error;
  static const Color statusPending = warning;
  static const Color statusCompleted = success;
  
  // Overlays et shadows
  static const Color overlay = Color(0x80000000);
  static const Color shadowLight = Color(0x0F000000);
  static const Color shadowMedium = Color(0x1A000000);
}
