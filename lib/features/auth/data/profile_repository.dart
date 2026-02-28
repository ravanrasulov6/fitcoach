import '../../../core/config/supabase_config.dart';
import 'user_profile.dart';

/// Manages profile CRUD operations against the Supabase `profiles` table.
/// Per @clean-code: Single Responsibility — only profile data, no auth logic.
class ProfileRepository {
  /// Fetch the profile for the given user ID.
  Future<UserProfile?> getProfile(String userId) async {
    final data = await SupabaseConfig.client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (data == null) return null;
    return UserProfile.fromJson(data);
  }

  /// Update profile fields for the given user ID.
  Future<void> updateProfile(String userId, Map<String, dynamic> updates) async {
    await SupabaseConfig.client
        .from('profiles')
        .update(updates)
        .eq('id', userId);
  }
}
