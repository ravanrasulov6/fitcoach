import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/supabase_config.dart';

/// Handles all authentication operations via Supabase Auth.
/// Per @clean-code: Do One Thing — only auth, profile CRUD is separate.
class AuthRepository {
  final SupabaseClient _client = SupabaseConfig.client;

  /// Sign in with email and password.
  Future<AuthResponse> signInWithEmail(String email, String password) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Register a new user and create their profile row.
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String role,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    final userId = response.user?.id;
    if (userId != null) {
      await _client.from('profiles').insert({
        'id': userId,
        'email': email,
        'full_name': fullName,
        'role': role,
      });
    }

    return response;
  }

  /// Sign out the current user.
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Stream of auth state changes (login/logout).
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  /// Current session, if any.
  Session? get currentSession => _client.auth.currentSession;

  /// Current user, if any.
  User? get currentUser => _client.auth.currentUser;

  /// Check if a user is currently logged in.
  bool get isAuthenticated => currentSession != null;
}
