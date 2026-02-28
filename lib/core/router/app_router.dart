import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/dashboard/presentation/athlete_dashboard.dart';
import '../../features/dashboard/presentation/coach_dashboard.dart';
import '../../features/nutrition/presentation/nutrition_plan_screen.dart';
import '../../features/marketplace/presentation/marketplace_screen.dart';
import '../../features/subscription/presentation/subscription_screen.dart';
import '../../features/coaching/presentation/coach_athletes_screen.dart';
import '../../features/coaching/presentation/athlete_videos_screen.dart';
import '../../features/coaching/presentation/video_assign_screen.dart';
import '../../features/nutrition/presentation/nutrition_portal_screen.dart';
import '../../features/dashboard/presentation/trainer_profile_screen.dart';
import '../../features/dashboard/presentation/trainer_reviews_screen.dart';
import '../../features/profile/presentation/personal_info_screen.dart';
import '../../features/profile/presentation/workout_history_screen.dart';
import '../../features/profile/presentation/settings_screen.dart';
import '../../features/profile/presentation/statistics_screen.dart';

/// AppRouter — Guest mode + premium page transitions.
class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String coachDashboard = '/coach';
  static const String nutrition = '/nutrition';
  static const String marketplace = '/market';
  static const String subscription = '/subscription';
  static const String coachAthletes = '/coach/athletes';
  static const String athleteVideos = '/athlete/videos';
  static const String videoAssign = '/coach/assign-video';
  static const String assignVideo = '/coach/assign-video';
  static const String trainerProfile = '/trainer/:id';
  static const String trainerReviews = '/trainer-reviews';
  static const String nutritionPortal = '/nutrition-portal';
  
  // Profile sub-routes
  static const String personalInfo = '/profile/personal-info';
  static const String workoutHistory = '/profile/workout-history';
  static const String statistics = '/profile/statistics';
  static const String settings = '/profile/settings';

  static final router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: onboarding, builder: (_, _) => const OnboardingScreen()),
      GoRoute(path: login, builder: (_, _) => const LoginScreen()),
      GoRoute(path: register, builder: (_, _) => const RegisterScreen()),

      // Dashboard — premium fade-scale animation on entry
      GoRoute(
        path: dashboard,
        pageBuilder: (context, state) {
          final isGuest = state.uri.queryParameters['guest'] == 'true';
          return CustomTransitionPage(
            key: state.pageKey,
            child: AthleteDashboard(isGuest: isGuest),
            transitionDuration: const Duration(milliseconds: 800),
            reverseTransitionDuration: const Duration(milliseconds: 400),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              // Fade + scale up + slight slide from bottom
              final fadeAnim = CurvedAnimation(parent: animation, curve: Curves.easeOut);
              final scaleAnim = Tween<double>(begin: 0.92, end: 1.0)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
              final slideAnim = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

              return FadeTransition(
                opacity: fadeAnim,
                child: ScaleTransition(
                  scale: scaleAnim,
                  child: SlideTransition(
                    position: slideAnim,
                    child: child,
                  ),
                ),
              );
            },
          );
        },
      ),

      // Coach dashboard — same premium animation
      GoRoute(
        path: coachDashboard,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const CoachDashboard(),
            transitionDuration: const Duration(milliseconds: 800),
            reverseTransitionDuration: const Duration(milliseconds: 400),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final fadeAnim = CurvedAnimation(parent: animation, curve: Curves.easeOut);
              final scaleAnim = Tween<double>(begin: 0.92, end: 1.0)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
              final slideAnim = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

              return FadeTransition(
                opacity: fadeAnim,
                child: ScaleTransition(
                  scale: scaleAnim,
                  child: SlideTransition(position: slideAnim, child: child),
                ),
              );
            },
          );
        },
      ),

      GoRoute(path: nutrition, builder: (_, _) => const NutritionPlanScreen()),
      GoRoute(path: nutritionPortal, builder: (_, _) => const NutritionPortalScreen()),
      GoRoute(
        path: marketplace,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const MarketplaceScreen(),
            transitionDuration: const Duration(milliseconds: 600),
            reverseTransitionDuration: const Duration(milliseconds: 400),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final fadeAnim = CurvedAnimation(parent: animation, curve: Curves.easeOut);
              final scaleAnim = Tween<double>(begin: 0.95, end: 1.0)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
              return FadeTransition(
                opacity: fadeAnim,
                child: ScaleTransition(scale: scaleAnim, child: child),
              );
            },
          );
        },
      ),
      GoRoute(
        path: subscription,
        pageBuilder: (_, _) => const MaterialPage(fullscreenDialog: true, child: SubscriptionScreen()),
      ),
      GoRoute(path: coachAthletes, builder: (_, _) => const CoachAthletesScreen()),
      GoRoute(path: athleteVideos, builder: (_, _) => const AthleteVideosScreen()),
      GoRoute(path: videoAssign, builder: (_, _) => const VideoAssignScreen()),
      GoRoute(
        path: trainerProfile,
        pageBuilder: (context, state) {
          final id = state.pathParameters['id'] ?? 'unknown';
          return CustomTransitionPage(
            key: state.pageKey,
            child: TrainerProfileScreen(trainerId: id),
            transitionDuration: const Duration(milliseconds: 600),
            reverseTransitionDuration: const Duration(milliseconds: 400),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final fadeAnim = CurvedAnimation(parent: animation, curve: Curves.easeOut);
              final slideAnim = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
                  .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
              return FadeTransition(
                opacity: fadeAnim,
                child: SlideTransition(position: slideAnim, child: child),
              );
            },
          );
        },
      ),
      GoRoute(
        path: trainerReviews,
        builder: (context, state) => const TrainerReviewsScreen(),
      ),
      // Profile Sub-pages (Modern slide transitions)
      GoRoute(
        path: personalInfo,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const PersonalInfoScreen(),
          transitionsBuilder: (ctx, anim, _, child) => SlideTransition(position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)), child: child),
        ),
      ),
      GoRoute(
        path: workoutHistory,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const WorkoutHistoryScreen(),
          transitionsBuilder: (ctx, anim, _, child) => SlideTransition(position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)), child: child),
        ),
      ),
      GoRoute(
        path: statistics,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const StatisticsScreen(),
          transitionsBuilder: (ctx, anim, _, child) => SlideTransition(position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)), child: child),
        ),
      ),
      GoRoute(
        path: settings,
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const SettingsScreen(),
          transitionsBuilder: (ctx, anim, _, child) => SlideTransition(position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)), child: child),
        ),
      ),
    ],
  );
}
