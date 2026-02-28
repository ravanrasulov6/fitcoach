import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Onboarding — Stitch dizaynı birebir.
/// Tam ekran foto, glassmorphism kart, "İndi Başla" butonu.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isCTAPressed = false;

  // Video controllers
  VideoPlayerController? _video1;
  VideoPlayerController? _video2;
  bool _isVideoInitialized = false;

  final _pages = const [
    _OnboardingData(
      title: 'Formanı bu gündən dəyiş',
      subtitle: 'Fərdiləşdirilmiş məşq planları ilə hədəflərinizə daha sürətli çatın',
      videoAsset: 'assets/videos/onboarding_1.mp4',
    ),
    _OnboardingData(
      title: 'Peşəkar dəstək al',
      subtitle: 'Təcrübəli məşqçilərdən birbaşa video tövsiyələr və qidalanma planları',
      videoAsset: 'assets/videos/onboarding_2.mp4',
    ),
    _OnboardingData(
      title: 'Nəticəni izlə',
      subtitle: 'Çəki, kalori və performans statistikalarını real vaxtda izləyin',
      videoAsset: 'assets/videos/onboarding_1.mp4', // Reusing first video
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initVideos();
  }

  Future<void> _initVideos() async {
    _video1 = VideoPlayerController.asset('assets/videos/onboarding_1.mp4');
    _video2 = VideoPlayerController.asset('assets/videos/onboarding_2.mp4');

    await Future.wait([
      _video1!.initialize(),
      _video2!.initialize(),
    ]);

    _video1!.setVolume(0);
    _video2!.setVolume(0);
    _video1!.setLooping(true);
    _video2!.setLooping(true);
    
    _video1!.play(); // play first by default

    if (mounted) {
      setState(() => _isVideoInitialized = true);
    }
  }

  void _onPageChanged(int idx) {
    setState(() => _currentPage = idx);
    // Pause all
    _video1?.pause();
    _video2?.pause();
    
    // Play current
    if (idx == 0 || idx == 2) {
      _video1?.play();
    } else if (idx == 1) {
      _video2?.play();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _video1?.dispose();
    _video2?.dispose();
    super.dispose();
  }

  Widget _buildVideoBackground() {
    if (!_isVideoInitialized) {
      return Container(color: AppColors.background);
    }

    final activeVideo = (_currentPage == 0 || _currentPage == 2) ? _video1 : _video2;
    
    if (activeVideo == null || !activeVideo.value.isInitialized) {
      return Container(color: AppColors.background);
    }

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: activeVideo.value.size.width,
          height: activeVideo.value.size.height,
          child: VideoPlayer(activeVideo),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Local Video Background (Offline-First @mobile-design)
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: _buildVideoBackground(),
          ),
          
          // Dark Overlay with Glassmorphism blur
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),

          // (Top bar removed based on user request)

          // Page content (transparent because video is behind)
          PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: _pages.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              return const SizedBox.shrink(); // No more big icons, video does the talking
            },
          ),

          // Bottom glassmorphism card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 30,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(begin: const Offset(0.0, 0.1), end: Offset.zero).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      _pages[_currentPage].title,
                      key: ValueKey<String>(_pages[_currentPage].title),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      _pages[_currentPage].subtitle,
                      key: ValueKey<String>(_pages[_currentPage].subtitle),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.textGrey,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Pagination dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (i) {
                      final isActive = i == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.primary : const Color(0xFFD1D5DB),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),

                  // Premium CTA Button (3D Touch Responsive)
                  GestureDetector(
                    onTapDown: (_) => setState(() => _isCTAPressed = true),
                    onTapUp: (_) => setState(() => _isCTAPressed = false),
                    onTapCancel: () => setState(() => _isCTAPressed = false),
                    onTap: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOutCubic,
                        );
                      } else {
                        context.go(AppRouter.login);
                      }
                    },
                    child: AnimatedScale(
                      scale: _isCTAPressed ? 0.95 : 1.0,
                      duration: const Duration(milliseconds: 150),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        transform: _isCTAPressed 
                          ? (Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(0.1))
                          : Matrix4.identity(),
                        alignment: FractionalOffset.center,
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primary, Color(0xFF5A67D8)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: _isCTAPressed ? 0.15 : 0.35),
                              blurRadius: _isCTAPressed ? 10 : 20,
                              offset: Offset(0, _isCTAPressed ? 4 : 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: Text(
                                _currentPage < 2 ? 'Davam et' : 'İndi Başla',
                                key: ValueKey<int>(_currentPage),
                                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward, color: Colors.white, size: 22),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Already registered
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Artıq hesabınız var? ', style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
                      GestureDetector(
                        onTap: () => context.go(AppRouter.login),
                        child: const Text(
                          'Giriş edin',
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),

                  // Guest Mode Button (Moved to bottom)
                  GestureDetector(
                    // We'll fix the route strictly to the dashboard path
                    onTap: () => context.go(AppRouter.dashboard),
                    child: const Text(
                      'Tətbiqi qonaq olaraq kəşf et',
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate()
             .fade(duration: 800.ms)
             .slideY(begin: 0.2, end: 0, duration: 800.ms, curve: Curves.easeOutCubic)
             .flip(begin: -0.05, end: 0, duration: 1000.ms, curve: Curves.easeOutCubic, perspective: 0.001),
          ),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String title;
  final String subtitle;
  final String videoAsset;

  const _OnboardingData({
    required this.title,
    required this.subtitle,
    required this.videoAsset,
  });
}
