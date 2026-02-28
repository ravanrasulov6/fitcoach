import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../core/config/supabase_config.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Splash screen — Stitch dizaynı birebir.
/// Gradient fon, dumbbell ikon, loading bar, arxa fonda şəffaf ikonlar.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  int _progressPercent = 0;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _progressController.addListener(() {
      setState(() {
        _progressPercent = (_progressController.value * 100).toInt();
      });
    });
    _progressController.forward();
    _checkSessionAndNavigate();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  Future<void> _checkSessionAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    final session = SupabaseConfig.client.auth.currentSession;
    if (session != null) {
      context.go(AppRouter.dashboard);
    } else {
      context.go(AppRouter.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.splashGradient),
        child: Stack(
          children: [
            // Background scattered icons
            ..._buildBackgroundIcons(),

            // Main content
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 3),

                  // Dumbbell icon in rounded square
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.fitness_center,
                      color: Colors.white,
                      size: 48,
                    ),
                  ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),

                  const SizedBox(height: 24),

                  // App name
                  Text(
                    AppStrings.appName,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                      color: Colors.white,
                    ),
                  ).animate().fade(duration: 800.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 8),

                  // Tagline
                  Text(
                    'Sağlam həyat, peşəkar nəzarət',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ).animate().fade(delay: 400.ms, duration: 800.ms),

                  const Spacer(flex: 3),

                  // Loading section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Tətbiq hazırlanır...',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              '$_progressPercent%',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        AnimatedBuilder(
                          animation: _progressController,
                          builder: (context, child) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: _progressController.value,
                                backgroundColor: Colors.white.withValues(alpha: 0.2),
                                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                minHeight: 6,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 600.ms),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBackgroundIcons() {
    final icons = [
      (Icons.favorite, 0.06, 80.0, 120.0),
      (Icons.self_improvement, 0.05, 280.0, 200.0),
      (Icons.directions_run, 0.07, 50.0, 400.0),
      (Icons.sports_gymnastics, 0.04, 300.0, 500.0),
      (Icons.monitor_heart, 0.06, 100.0, 650.0),
      (Icons.sports_martial_arts, 0.05, 250.0, 100.0),
    ];

    return icons.map((data) {
      return Positioned(
        left: data.$3,
        top: data.$4,
        child: Icon(
          data.$1,
          color: Colors.white.withValues(alpha: data.$2),
          size: 40,
        ),
      );
    }).toList();
  }
}
