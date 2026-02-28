import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/coaching_repository.dart';
import '../data/video_repository.dart';
import '../data/coach_athlete.dart';
import '../data/video_assignment.dart';

/// Singleton provider for CoachingRepository.
final coachingRepositoryProvider = Provider<CoachingRepository>((ref) {
  return CoachingRepository();
});

/// Singleton provider for VideoRepository.
final videoRepositoryProvider = Provider<VideoRepository>((ref) {
  return VideoRepository();
});

/// FutureProvider.family to fetch athletes for a given coach.
final myAthletesProvider = FutureProvider.family<List<CoachAthlete>, String>(
  (ref, coachId) async {
    return ref.read(coachingRepositoryProvider).getMyAthletes(coachId);
  },
);

/// FutureProvider.family to fetch video assignments for an athlete.
final athleteVideosProvider = FutureProvider.family<List<VideoAssignment>, String>(
  (ref, athleteId) async {
    return ref.read(videoRepositoryProvider).getVideosForAthlete(athleteId);
  },
);

/// FutureProvider.family to fetch videos assigned by a coach.
final coachVideosProvider = FutureProvider.family<List<VideoAssignment>, String>(
  (ref, coachId) async {
    return ref.read(videoRepositoryProvider).getVideosByCoach(coachId);
  },
);
