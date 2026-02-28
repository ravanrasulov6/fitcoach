/// DTO for a video assignment from coach to athlete.
/// Per @clean-code: Data Transfer Object with factory constructors.
class VideoAssignment {
  final String id;
  final String coachId;
  final String athleteId;
  final String gumletAssetId;
  final String title;
  final String? description;
  final bool isWatched;
  final DateTime assignedAt;

  const VideoAssignment({
    required this.id,
    required this.coachId,
    required this.athleteId,
    required this.gumletAssetId,
    required this.title,
    this.description,
    this.isWatched = false,
    required this.assignedAt,
  });

  factory VideoAssignment.fromJson(Map<String, dynamic> json) {
    return VideoAssignment(
      id: json['id'] as String,
      coachId: json['coach_id'] as String,
      athleteId: json['athlete_id'] as String,
      gumletAssetId: json['gumlet_asset_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      isWatched: json['is_watched'] as bool? ?? false,
      assignedAt: DateTime.parse(json['assigned_at'] as String),
    );
  }

  Map<String, dynamic> toInsertJson() {
    return {
      'coach_id': coachId,
      'athlete_id': athleteId,
      'gumlet_asset_id': gumletAssetId,
      'title': title,
      'description': description,
    };
  }
}
