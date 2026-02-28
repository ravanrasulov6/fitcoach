import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/router/app_router.dart';
import '../../../core/config/supabase_config.dart';
import '../../../core/widgets/guest_lock_overlay.dart';
import '../../nutrition/presentation/nutrition_portal_screen.dart';
import '../../plan/presentation/plan_screen.dart';
import '../../profile/presentation/profile_screen.dart';

/// Athlete Dashboard — Premium UI.
/// Banner carousel, axtarış, guest mode, Inter/Outfit fontlar.
class AthleteDashboard extends StatefulWidget {
  final bool isGuest;
  const AthleteDashboard({super.key, this.isGuest = false});

  @override
  State<AthleteDashboard> createState() => _AthleteDashboardState();
}

class _AthleteDashboardState extends State<AthleteDashboard> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.light().copyWith(
        colorScheme: ColorScheme.light(primary: AppColors.primary),
        scaffoldBackgroundColor: Colors.white, // Changed to pure white to match screenshot
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: IndexedStack(
          index: _currentTab,
          children: [
            _HomeTab(onNavigate: (t) => setState(() => _currentTab = t), isGuest: widget.isGuest),
            GuestLockOverlay(isGuest: widget.isGuest, child: const PlanScreen()),
            const _ScannerTab(),
            GuestLockOverlay(isGuest: widget.isGuest, child: const NutritionPortalScreen()),
            GuestLockOverlay(isGuest: widget.isGuest, child: ProfileScreen(onLogout: _handleLogout)),
          ],
        )),
        bottomNavigationBar: _BottomNav(
          currentIndex: _currentTab,
          onTap: (i) => setState(() => _currentTab = i),
        ),
      ),
    );
  }

  Future<void> _handleLogout() async {
    final router = GoRouter.of(context);
    await SupabaseConfig.client.auth.signOut();
    router.go(AppRouter.login);
  }
}

// ━━━━━━━━━━━━━━━━━━━ BOTTOM NAV ━━━━━━━━━━━━━━━━━━━
class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.home_rounded, label: 'Ana', index: 0, current: currentIndex, onTap: onTap),
              _NavItem(icon: Icons.calendar_today_rounded, label: 'Plan', index: 1, current: currentIndex, onTap: onTap),
              // Center scan button
              GestureDetector(
                onTap: () => onTap(2),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    gradient: currentIndex == 2
                        ? const LinearGradient(colors: [Color(0xFF764BA2), Color(0xFFE040FB)])
                        : AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: const Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 26),
                ),
              ),
              _NavItem(icon: Icons.restaurant_menu_rounded, label: 'Yemək', index: 3, current: currentIndex, onTap: onTap),
              _NavItem(icon: Icons.person_outline_rounded, label: 'Profil', index: 4, current: currentIndex, onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int current;
  final ValueChanged<int> onTap;
  const _NavItem({required this.icon, required this.label, required this.index, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 56, height: 48, // ≥48px touch target
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(2),
            child: Icon(icon, color: active ? AppColors.primary : const Color(0xFF9CA3AF), size: active ? 26 : 24),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTheme.label(size: 10, color: active ? AppColors.primary : const Color(0xFF9CA3AF), weight: active ? FontWeight.w700 : FontWeight.w500)),
        ]),
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━ TAP FEEDBACK WRAPPER ━━━━━━━━━━━━━━━━━━━
class _TapScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _TapScale({required this.child, this.onTap});

  @override
  State<_TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<_TapScale> with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.96),
      onTapUp: (_) { setState(() => _scale = 1.0); widget.onTap?.call(); },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(scale: _scale, duration: const Duration(milliseconds: 120), child: widget.child),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━ TAB 0: ANA SƏHIFƏ ━━━━━━━━━━━━━━━━━━━
class _HomeTab extends StatefulWidget {
  final void Function(int) onNavigate;
  final bool isGuest;
  const _HomeTab({required this.onNavigate, required this.isGuest});

  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<_HomeTab> {
  final PageController _bannerController = PageController();
  int _bannerPage = 0;
  Timer? _autoScrollTimer;

  static const _banners = [
    _BannerData(
      'Güc Məşqi',
      'Aşağı bədən proqramı',
      Icons.fitness_center,
      AppColors.bannerStrength,
      'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?w=800&h=400&fit=crop&q=80',
    ),
    _BannerData(
      'Kardio',
      '30 dəqiqəlik yanma proqramı',
      Icons.directions_run,
      AppColors.bannerCardio,
      'https://images.unsplash.com/photo-1550345332-09e3ac987658?w=800&h=400&fit=crop&q=80',
    ),
    _BannerData(
      'Yoga',
      'Bədəni rahatlat, zehni gücləndir',
      Icons.self_improvement,
      AppColors.bannerYoga,
      'https://images.unsplash.com/photo-1599901860904-17e6ed7083a0?w=800&h=400&fit=crop&q=80',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_bannerController.hasClients) return;
      final next = (_bannerPage + 1) % _banners.length;
      _bannerController.animateToPage(next, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildHeader()),
        SliverToBoxAdapter(child: _buildSearchBar()),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: _buildBannerCarousel()),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
        SliverToBoxAdapter(child: _buildTrendingCoaches()),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        SliverToBoxAdapter(child: _buildPromoBanner()),
        // Keep these if they were part of the previous layout further down
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // FITCOACH Logo
          Row(
            children: [
              Text('FIT', style: AppTheme.heading(size: 22, color: AppColors.primary)),
              Text('C', style: AppTheme.heading(size: 22, color: AppColors.textDark)),
              const Icon(Icons.fitness_center, color: AppColors.primary, size: 20),
              Text('ACH', style: AppTheme.heading(size: 22, color: AppColors.textDark)),
            ],
          ),
          // Actions (Notif + Profile)
          Row(
            children: [
              const Stack(
                alignment: Alignment.topRight,
                children: [
                  Icon(Icons.notifications_none_rounded, color: Color(0xFF9CA3AF), size: 28),
                  Positioned(
                    right: 2,
                    top: 2,
                    child: CircleAvatar(backgroundColor: Color(0xFFFF6B6B), radius: 4),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&h=100&fit=crop'), // Placeholder avatar
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6), // Very light grey
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 12),
              child: Icon(Icons.search_rounded, color: Color(0xFF9CA3AF), size: 22),
            ),
            Expanded(
              child: TextField(
                style: AppTheme.body(size: 15, color: AppColors.textDark),
                decoration: InputDecoration(
                  hintText: 'Idman növü və ya məşqçi axtar',
                  hintStyle: AppTheme.body(size: 15, color: const Color(0xFF9CA3AF)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: PageView.builder(
              controller: _bannerController,
              onPageChanged: (i) => setState(() => _bannerPage = i),
              physics: const BouncingScrollPhysics(),
              itemCount: _banners.length,
              itemBuilder: (context, index) {
                final b = _banners[index];
                return _TapScale(
                  onTap: () {
                    // Navigate to banner details or equivalent
                  },
                  child: _buildSingleBanner(
                    title: b.title,
                    buttonText: 'Başla →',
                    imageUrl: b.imageUrl,
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (index) {
            final active = index == _bannerPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: active ? 20 : 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: active ? AppColors.primary : const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        )
      ],
    );
  }

  Widget _buildSingleBanner({required String title, required String buttonText, required String imageUrl}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.3), BlendMode.darken),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1.5),
              borderRadius: BorderRadius.circular(20),
              color: Colors.black.withValues(alpha: 0.2),
            ),
            child: Text(buttonText, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingCoaches() {
    final mockCoaches = [
      {'name': 'İsrafil Rzabəyli', 'cat': 'Fitness', 'rating': '4.9', 'time': '10:00 - 18:00', 'img': 'https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?w=400&h=300&fit=crop'},
      {'name': 'Seymur Hüseynov', 'cat': 'CrossFit', 'rating': '4.8', 'time': '08:00 - 15:00', 'img': 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=400&h=300&fit=crop'},
      {'name': 'Aysel Məmmədova', 'cat': 'Yoga', 'rating': '5.0', 'time': '07:00 - 12:00', 'img': 'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=400&h=300&fit=crop'},
      {'name': 'Kənan Əliyev', 'cat': 'Ağırlıq', 'rating': '4.7', 'time': '12:00 - 20:00', 'img': 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400&h=300&fit=crop'},
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Trend Məşqçilər', style: AppTheme.heading(size: 18)),
              Text('Hamısına bax', style: TextStyle(color: const Color(0xFFEC4899), fontSize: 14, fontWeight: FontWeight.w600, decoration: TextDecoration.underline, decorationColor: const Color(0xFFEC4899))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 240,
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const BouncingScrollPhysics(),
              itemCount: mockCoaches.length,
              itemBuilder: (context, index) {
                final coach = mockCoaches[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _TapScale(
                    onTap: () {
                      context.push(AppRouter.trainerProfile.replaceAll(':id', coach['name']!));
                    },
                    child: _buildCoachCard(
                      name: coach['name']!,
                      category: coach['cat']!,
                      rating: coach['rating']!,
                      time: coach['time']!,
                      imageUrl: coach['img']!,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCoachCard({required String name, required String category, required String rating, required String time, required String imageUrl}) {
    return Container(
      width: 200,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(imageUrl, height: 130, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                const SizedBox(height: 4),
                Text(name, style: AppTheme.heading(size: 16)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Color(0xFFFBBF24), size: 16),
                    const SizedBox(width: 4),
                    Text(rating, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    const Icon(Icons.access_time_rounded, color: Color(0xFF9CA3AF), size: 14),
                    const SizedBox(width: 4),
                    Text(time, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 100,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF2E3192), Color(0xFF1BFFFF)], begin: Alignment.centerLeft, end: Alignment.centerRight),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Background placeholder for the 3D icons (simplified to emoji/icons for now if no assets exist)
          Positioned(
            left: -10,
            bottom: -10,
            child: Opacity(opacity: 0.2, child: Icon(Icons.fitness_center, color: Colors.white, size: 80)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                   padding: EdgeInsets.zero,
                   child: const Text('20%-dək endirim', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 4),
                const Text('bütün paketlərdə', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Duplicate removed

  // Duplicate removed

  // Duplicate removed

  // Unused methods removed to match new layout
}

class _BannerData {
  final String title, subtitle;
  final IconData icon;
  final LinearGradient gradient;
  final String imageUrl;
  const _BannerData(this.title, this.subtitle, this.icon, this.gradient, this.imageUrl);
}

// ━━━━━━━━━━━━━━━━━━━ TAB 2: BARKOD SKANER ━━━━━━━━━━━━━━━━━━━
class _ScannerTab extends StatelessWidget {
  const _ScannerTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 250, height: 250,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 2)),
            child: Stack(children: [
              Center(child: Icon(Icons.qr_code_scanner_rounded, size: 80, color: AppColors.primary.withValues(alpha: 0.25))),
              ...[Alignment.topLeft, Alignment.topRight, Alignment.bottomLeft, Alignment.bottomRight].map((a) =>
                Align(alignment: a, child: Container(width: 40, height: 40, decoration: BoxDecoration(border: Border(
                  top: (a == Alignment.topLeft || a == Alignment.topRight) ? const BorderSide(color: AppColors.primary, width: 4) : BorderSide.none,
                  bottom: (a == Alignment.bottomLeft || a == Alignment.bottomRight) ? const BorderSide(color: AppColors.primary, width: 4) : BorderSide.none,
                  left: (a == Alignment.topLeft || a == Alignment.bottomLeft) ? const BorderSide(color: AppColors.primary, width: 4) : BorderSide.none,
                  right: (a == Alignment.topRight || a == Alignment.bottomRight) ? const BorderSide(color: AppColors.primary, width: 4) : BorderSide.none,
                ))))),
            ]),
          ),
          const SizedBox(height: 32),
          Text('Barkod Skan', style: AppTheme.heading(size: 24)),
          const SizedBox(height: 8),
          Text('Qida məhsulunun barkodunu skan edərək\nkalori və makro məlumatlarını öyrənin', textAlign: TextAlign.center, style: AppTheme.body(size: 14)),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, height: 52, child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt_rounded, color: Colors.white),
            label: Text('Skan et', style: AppTheme.heading(size: 16, color: Colors.white)),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          )),
        ]),
      ),
    );
  }
}


