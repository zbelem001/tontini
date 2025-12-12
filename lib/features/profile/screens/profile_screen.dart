import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_button.dart';
import '../../auth/providers/auth_provider.dart';

/// Écran de profil utilisateur TONTINI
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('Aucun utilisateur connecté'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // TODO: Navigation vers paramètres
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppDimensions.elementMargin),
            
            // Header avec avatar et nom
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      AppAvatar(
                        imageUrl: user.photoUrl,
                        name: user.name,
                        size: AvatarSize.xl,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.background,
                              width: 3,
                            ),
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20,
                            ),
                            onPressed: () {
                              // TODO: Changer la photo de profil
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.elementMargin),
                  Text(
                    user.name,
                    style: AppTextStyles.h2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.tinyMargin),
                  Text(
                    user.email,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppDimensions.sectionMargin),
            
            // Score de réputation (placeholder pour Phase 3)
            AppCard(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Score de réputation',
                        style: AppTextStyles.h4,
                      ),
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.smallMargin),
                        decoration: BoxDecoration(
                          color: AppColors.success.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '95%',
                          style: AppTextStyles.h3.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.elementMargin),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                        icon: Icons.group_outlined,
                        label: 'Tontines',
                        value: '5',
                      ),
                      _buildStatItem(
                        icon: Icons.payments_outlined,
                        label: 'Total cotisé',
                        value: '2.5M',
                      ),
                      _buildStatItem(
                        icon: Icons.check_circle_outline,
                        label: 'Ponctualité',
                        value: '98%',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppDimensions.sectionMargin),
            
            // Informations personnelles
            Text(
              'Informations personnelles',
              style: AppTextStyles.h4,
            ),
            const SizedBox(height: AppDimensions.smallMargin),
            
            _buildInfoItem(
              icon: Icons.person_outline,
              label: 'Nom complet',
              value: user.name,
              onTap: () {
                // TODO: Modifier le nom
              },
            ),
            
            const SizedBox(height: AppDimensions.tinyMargin),
            
            _buildInfoItem(
              icon: Icons.phone_outlined,
              label: 'Téléphone',
              value: user.phone,
              onTap: () {
                // TODO: Modifier le téléphone
              },
            ),
            
            const SizedBox(height: AppDimensions.tinyMargin),
            
            _buildInfoItem(
              icon: Icons.email_outlined,
              label: 'Email',
              value: user.email,
              onTap: () {
                // TODO: Modifier l'email
              },
            ),
            
            const SizedBox(height: AppDimensions.sectionMargin),
            
            // Menu paramètres
            Text(
              'Paramètres',
              style: AppTextStyles.h4,
            ),
            const SizedBox(height: AppDimensions.smallMargin),
            
            _buildMenuItem(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () {
                // TODO: Navigation notifications
              },
            ),
            
            const SizedBox(height: AppDimensions.tinyMargin),
            
            _buildMenuItem(
              icon: Icons.security_outlined,
              title: 'Sécurité',
              subtitle: 'Mot de passe, 2FA',
              onTap: () {
                // TODO: Navigation sécurité
              },
            ),
            
            const SizedBox(height: AppDimensions.tinyMargin),
            
            _buildMenuItem(
              icon: Icons.language_outlined,
              title: 'Langue',
              subtitle: 'Français',
              onTap: () {
                // TODO: Changer langue
              },
            ),
            
            const SizedBox(height: AppDimensions.tinyMargin),
            
            _buildMenuItem(
              icon: Icons.info_outline,
              title: 'À propos',
              onTap: () {
                // TODO: À propos
              },
            ),
            
            const SizedBox(height: AppDimensions.sectionMargin),
            
            // Bouton déconnexion
            AppButton(
              text: 'Se déconnecter',
              variant: ButtonVariant.danger,
              onPressed: () {
                _showLogoutDialog(context, ref);
              },
              leftIcon: Icons.logout,
            ),
            
            const SizedBox(height: AppDimensions.sectionMargin),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: AppDimensions.iconSizeLarge,
          color: AppColors.primary,
        ),
        const SizedBox(height: AppDimensions.tinyMargin / 2),
        Text(
          value,
          style: AppTextStyles.h3.copyWith(
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppDimensions.tinyMargin / 2),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.smallMargin),
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(AppDimensions.smallMargin),
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconSizeLarge,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppDimensions.smallMargin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: AppDimensions.tinyMargin / 2),
                Text(
                  value,
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),
          if (onTap != null)
            const Icon(
              Icons.chevron_right,
              color: AppColors.textTertiary,
            ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            size: AppDimensions.iconSizeLarge,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: AppDimensions.smallMargin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: AppDimensions.tinyMargin / 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              ref.read(authProvider.notifier).logout();
              Navigator.pop(context);
            },
            child: const Text(
              'Déconnecter',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
