/// DTO for user profile data stored in the `profiles` table.
/// Per @clean-code: Data Transfer Object — public fields, factory constructors.
class UserProfile {
  final String id;
  final String email;
  final String fullName;
  final String role; // 'athlete' or 'coach'
  final String? avatarUrl;
  final DateTime createdAt;

  const UserProfile({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.avatarUrl,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      email: json['email'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      role: json['role'] as String? ?? 'athlete',
      avatarUrl: json['avatar_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'role': role,
      'avatar_url': avatarUrl,
    };
  }

  bool get isCoach => role == 'coach';
  bool get isAthlete => role == 'athlete';
}
