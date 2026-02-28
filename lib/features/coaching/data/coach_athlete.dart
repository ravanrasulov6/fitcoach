/// DTO for coach-athlete relationship.
class CoachAthlete {
  final String id;
  final String coachId;
  final String athleteId;
  final String status; // 'pending', 'active', 'removed'
  final DateTime createdAt;

  // Joined profile data (optional, from query joins)
  final String? athleteName;
  final String? athleteEmail;

  const CoachAthlete({
    required this.id,
    required this.coachId,
    required this.athleteId,
    required this.status,
    required this.createdAt,
    this.athleteName,
    this.athleteEmail,
  });

  factory CoachAthlete.fromJson(Map<String, dynamic> json) {
    // Handle nested profile join if present
    final profile = json['profiles'] as Map<String, dynamic>?;
    return CoachAthlete(
      id: json['id'] as String,
      coachId: json['coach_id'] as String,
      athleteId: json['athlete_id'] as String,
      status: json['status'] as String? ?? 'pending',
      createdAt: DateTime.parse(json['created_at'] as String),
      athleteName: profile?['full_name'] as String?,
      athleteEmail: profile?['email'] as String?,
    );
  }

  bool get isActive => status == 'active';
}
