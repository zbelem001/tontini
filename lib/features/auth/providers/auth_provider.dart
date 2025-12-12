import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

/// État d'authentification
class AuthState {
  final UserModel? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// Provider d'authentification
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _checkAuthStatus();
  }

  /// Vérifie si l'utilisateur est déjà connecté
  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user');
      
      if (userJson != null) {
        // TODO: Reconstituer l'utilisateur depuis le JSON
        // final user = UserModel.fromJson(jsonDecode(userJson));
        state = state.copyWith(
          // user: user,
          isAuthenticated: true,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de la vérification de l\'authentification',
        isLoading: false,
      );
    }
  }

  /// Connexion avec email et mot de passe
  Future<bool> login({
    required String emailOrPhone,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    
    try {
      // TODO: Appel API de connexion
      await Future.delayed(const Duration(seconds: 2)); // Simulation
      
      // Utilisateur factice pour démo
      final user = UserModel(
        id: 'demo-user-id',
        name: 'Kouassi Konan',
        email: emailOrPhone,
        phone: '+225 07 07 07 07 07',
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );
      
      // Sauvegarde locale
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', user.toJson().toString());
      await prefs.setString('token', 'demo-token');
      
      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        isLoading: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de la connexion',
        isLoading: false,
      );
      return false;
    }
  }

  /// Inscription
  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    
    try {
      // TODO: Appel API d'inscription
      await Future.delayed(const Duration(seconds: 2)); // Simulation
      
      final user = UserModel(
        id: 'new-user-id',
        name: name,
        email: email,
        phone: phone,
        createdAt: DateTime.now(),
      );
      
      // Sauvegarde locale
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', user.toJson().toString());
      await prefs.setString('token', 'demo-token');
      
      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        isLoading: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de l\'inscription',
        isLoading: false,
      );
      return false;
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user');
      await prefs.remove('token');
      
      state = AuthState();
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de la déconnexion',
        isLoading: false,
      );
    }
  }

  /// Récupération de mot de passe
  Future<bool> resetPassword({required String email}) async {
    state = state.copyWith(isLoading: true);
    
    try {
      // TODO: Appel API de récupération de mot de passe
      await Future.delayed(const Duration(seconds: 2)); // Simulation
      
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de la récupération du mot de passe',
        isLoading: false,
      );
      return false;
    }
  }

  /// Mettre à jour le profil utilisateur
  Future<bool> updateProfile({
    String? name,
    String? phone,
    String? photoUrl,
  }) async {
    if (state.user == null) return false;
    
    state = state.copyWith(isLoading: true);
    
    try {
      // TODO: Appel API de mise à jour profil
      await Future.delayed(const Duration(seconds: 1)); // Simulation
      
      final updatedUser = state.user!.copyWith(
        name: name ?? state.user!.name,
        phone: phone ?? state.user!.phone,
        photoUrl: photoUrl ?? state.user!.photoUrl,
      );
      
      // Sauvegarde locale
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', updatedUser.toJson().toString());
      
      state = state.copyWith(
        user: updatedUser,
        isLoading: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        error: 'Erreur lors de la mise à jour du profil',
        isLoading: false,
      );
      return false;
    }
  }
}

/// Provider global d'authentification
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
