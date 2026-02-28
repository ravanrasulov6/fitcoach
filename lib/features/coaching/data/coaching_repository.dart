import '../../../core/config/supabase_config.dart';
import 'coach_athlete.dart';

/// Manages coach-athlete relationships in Supabase.
/// Per @clean-code: Single Responsibility — only relationship CRUD.
class CoachingRepository {
  /// Get all athletes for the current coach.
  Future<List<CoachAthlete>> getMyAthletes(String coachId) async {
    final data = await SupabaseConfig.client
        .from('coach_athletes')
        .select('*, profiles!coach_athletes_athlete_id_fkey(*)')
        .eq('coach_id', coachId)
        .neq('status', 'removed')
        .order('created_at', ascending: false);

    return (data as List).map((e) => CoachAthlete.fromJson(e)).toList();
  }

  /// Add an athlete by their email (looks up profile first).
  Future<void> addAthleteByEmail(String coachId, String athleteEmail) async {
    // Find athlete profile by email
    final profile = await SupabaseConfig.client
        .from('profiles')
        .select('id')
        .eq('email', athleteEmail)
        .eq('role', 'athlete')
        .maybeSingle();

    if (profile == null) {
      throw Exception('Bu e-poçt ilə idmançı tapılmadı');
    }

    await SupabaseConfig.client.from('coach_athletes').insert({
      'coach_id': coachId,
      'athlete_id': profile['id'],
      'status': 'active',
    });
  }

  /// Remove an athlete relationship (soft delete).
  Future<void> removeAthlete(String relationshipId) async {
    await SupabaseConfig.client
        .from('coach_athletes')
        .update({'status': 'removed'})
        .eq('id', relationshipId);
  }
}
