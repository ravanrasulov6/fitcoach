import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/auth_repository.dart';
import '../data/profile_repository.dart';
import '../data/user_profile.dart';

/// Singleton provider for the AuthRepository.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

/// Singleton provider for the ProfileRepository.
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

/// StreamProvider that listens to Supabase auth state changes.
final authStateProvider = StreamProvider<AuthState>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

/// FutureProvider for the current user's profile.
/// Automatically re-fetches when auth state changes.
final currentProfileProvider = FutureProvider<UserProfile?>((ref) async {
  final authState = ref.watch(authStateProvider);
  final userId = authState.whenOrNull(
    data: (state) => state.session?.user.id,
  );

  if (userId == null) return null;

  final profileRepo = ref.read(profileRepositoryProvider);
  return profileRepo.getProfile(userId);
});
