import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/config/supabase_config.dart';
import '../../../core/config/gumlet_config.dart';
import 'video_assignment.dart';

/// Manages Gumlet video uploads and Supabase video assignments.
/// Per @clean-code: Do One Thing — video lifecycle only.
class VideoRepository {
  /// Request a direct upload URL from Gumlet.
  Future<Map<String, dynamic>> createDirectUpload(String title) async {
    final response = await http.post(
      Uri.parse(GumletConfig.directUploadUrl),
      headers: {
        'Authorization': 'Bearer ${GumletConfig.apiKey}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'collection_id': GumletConfig.collectionId,
        'title': title,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    throw Exception('Gumlet upload URL yaradıla bilmədi: ${response.body}');
  }

  /// Upload video bytes to Gumlet via the direct upload URL.
  Future<void> uploadVideoToGumlet(String uploadUrl, List<int> videoBytes) async {
    final response = await http.put(
      Uri.parse(uploadUrl),
      headers: {'Content-Type': 'application/octet-stream'},
      body: videoBytes,
    );

    if (response.statusCode != 200) {
      throw Exception('Video yüklənmədi: ${response.statusCode}');
    }
  }

  /// Assign a video to an athlete in Supabase.
  Future<void> assignVideoToAthlete({
    required String coachId,
    required String athleteId,
    required String gumletAssetId,
    required String title,
    String? description,
  }) async {
    await SupabaseConfig.client.from('video_assignments').insert({
      'coach_id': coachId,
      'athlete_id': athleteId,
      'gumlet_asset_id': gumletAssetId,
      'title': title,
      'description': description,
    });
  }

  /// Get all video assignments for a specific athlete.
  Future<List<VideoAssignment>> getVideosForAthlete(String athleteId) async {
    final data = await SupabaseConfig.client
        .from('video_assignments')
        .select()
        .eq('athlete_id', athleteId)
        .order('assigned_at', ascending: false);

    return (data as List).map((e) => VideoAssignment.fromJson(e)).toList();
  }

  /// Get all video assignments a coach has created.
  Future<List<VideoAssignment>> getVideosByCoach(String coachId) async {
    final data = await SupabaseConfig.client
        .from('video_assignments')
        .select()
        .eq('coach_id', coachId)
        .order('assigned_at', ascending: false);

    return (data as List).map((e) => VideoAssignment.fromJson(e)).toList();
  }

  /// Mark a video as watched.
  Future<void> markAsWatched(String assignmentId) async {
    await SupabaseConfig.client
        .from('video_assignments')
        .update({'is_watched': true})
        .eq('id', assignmentId);
  }
}
