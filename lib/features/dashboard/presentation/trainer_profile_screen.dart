import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class TrainerProfileScreen extends StatefulWidget {
  final String trainerId;
  const TrainerProfileScreen({super.key, required this.trainerId});

  @override
  State<TrainerProfileScreen> createState() => _TrainerProfileScreenState();
}

class _TrainerProfileScreenState extends State<TrainerProfileScreen> {
  bool _isAnnually = false;

  void _showSubscriptionBottomSheet(BuildContext context, bool isPremium) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Seçilmiş Plan', style: AppTheme.heading(size: 16)),
                const SizedBox(height: 8),
                Text(
                  isPremium ? 'Premium Plan' : 'Standart Plan',
                  style: AppTheme.heading(size: 24).copyWith(color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                Text(
                  isPremium 
                      ? '${_isAnnually ? 129 * 12 * 0.8 : 129} AZN / ${_isAnnually ? 'il' : 'ay'}'
                      : '${_isAnnually ? 79 * 12 * 0.8 : 79} AZN / ${_isAnnually ? 'il' : 'ay'}',
                  style: AppTheme.heading(size: 20),
                ),
                const SizedBox(height: 16),
                Text(
                  isPremium 
                      ? 'Fərdi diet planı, canlı dəstək, prioritet cavab və bədən analizi daxildir.'
                      : 'Həftəlik diet planı, video məşqlər və gündə 5 sual hüququ daxildir.',
                  style: AppTheme.body(size: 14, color: Colors.grey[600]!),
                ),
                const SizedBox(height: 32),
                _AnimatedButton(
                  onTap: () {
                    context.pop(); // Close sheet
                    // Proceed to checkout logic
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Təsdiqlə və Davam et',
                      style: AppTheme.label(size: 16, color: Colors.white, weight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 32), // Safe area bottom padding
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAboutSection(),
                  const SizedBox(height: 32),
                  _buildReviewsSection(),
                  const SizedBox(height: 32),
                  _buildSubscriptionSection(),
                  const SizedBox(height: 48), // Bottom safe space
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 380,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: _AnimatedButton(
          onTap: () => context.pop(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?w=800&h=800&fit=crop',
              fit: BoxFit.cover,
            ),
            // Gradient Overlay for text readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 20,
              right: 20,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E).withValues(alpha: 0.6), // Dark glass
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.15), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Anar Əliyev', style: AppTheme.heading(size: 24).copyWith(color: Colors.white)),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF5AA6F2), // Light blue from screenshot
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text('Şəxsi Məşqçi (PT)', style: AppTheme.label(size: 11, color: Colors.white, weight: FontWeight.w700)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Color(0xFFFFB800), size: 18),
                            const SizedBox(width: 4),
                            Text('4.9 (120 rəy)', style: AppTheme.body(size: 13, color: Colors.white)),
                            const SizedBox(width: 16),
                            const Icon(Icons.business_center_outlined, color: Colors.white70, size: 18),
                            const SizedBox(width: 4),
                            Text('7 il təcrübə', style: AppTheme.body(size: 13, color: Colors.white)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text('İxtisas: Kütlə artırma | Çəki azaltma', style: AppTheme.body(size: 14, color: Colors.white)),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _AnimatedButton(
                                    onTap: () => _showSubscriptionBottomSheet(context, true), // Default to premium
                                    child: Container(
                                      height: 52,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], // Purple-blue gradient from screenshot
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text('Qoşul', style: AppTheme.label(size: 16, color: Colors.white, weight: FontWeight.w700)),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  // Invisible spacer to match the text height of other columns
                                  Text(
                                    '',
                                    style: AppTheme.label(size: 10, color: Colors.transparent),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _AnimatedButton(
                                  onTap: () {
                                    // Navigate to messages
                                  },
                                  child: Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 24),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Mesaj yaz',
                                  style: AppTheme.label(size: 10, color: Colors.white.withValues(alpha: 0.8), weight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _AnimatedButton(
                                  onTap: () {
                                    // TODO: Open welcome video player overlay/dialog
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Xoş gəldin videosu tezliklə əlavə olunacaq')),
                                    );
                                  },
                                  child: Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Promo video',
                                  style: AppTheme.label(size: 10, color: Colors.white.withValues(alpha: 0.8), weight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isAboutExpanded = false;

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Məşqçi haqqında', style: AppTheme.heading(size: 18)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedCrossFade(
                firstChild: Text(
                  'Peşəkar fitness mütəxəssisi olaraq, sizin sağlamlıq və forma hədəflərinizə çatmağınıza kömək edirəm. Fərdi yanaşma və elmi...',
                  style: AppTheme.body(size: 14, color: AppColors.textDark).copyWith(height: 1.5),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                secondChild: Text(
                  'Peşəkar fitness mütəxəssisi olaraq, sizin sağlamlıq və forma hədəflərinizə çatmağınıza kömək edirəm. Fərdi yanaşma və elmi əsaslı proqramlarla bədəninizi yenidən kəşf edin. 7 illik təcrübəm ilə həm kütlə artımı, həm də çəki atma üzrə ixtisaslaşmışam. Hər bir tələbəm üçün fərdi məşq və qidalanma planı hazırlayıram. Sağlam həyat tərzini bir vərdişə çevirmək üçün mənə qoşulun.',
                  style: AppTheme.body(size: 14, color: AppColors.textDark).copyWith(height: 1.5),
                ),
                crossFadeState: _isAboutExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
                sizeCurve: Curves.easeInOutCubic,
              ),
              const SizedBox(height: 8),
              Center(
                child: GestureDetector(
                  onTap: () => setState(() => _isAboutExpanded = !_isAboutExpanded),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0), // Touch target ≥ 48px
                    child: Icon(
                      _isAboutExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                      color: Colors.grey[400],
                      size: 28,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad},
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      _buildStatCard('250+', 'tələbə'),
                      const SizedBox(width: 12),
                      _buildStatCard('1.2K', 'məşq saatı'),
                      const SizedBox(width: 12),
                      _buildStatCard('95%', 'məmnuniyyət'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value, style: AppTheme.heading(size: 18).copyWith(color: AppColors.primary)),
          const SizedBox(height: 4),
          Text(label, style: AppTheme.label(size: 12, color: Colors.grey[600]!)),
        ],
      ),
    );
  }

  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Yorumlar', style: AppTheme.heading(size: 18)),
            GestureDetector(
              onTap: () => context.push('/trainer-reviews'),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Text('Hamısına bax', style: AppTheme.label(size: 14, color: AppColors.primary, weight: FontWeight.w600)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad},
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildReviewCard('Elgiz R.', '4 ayda 15kg çəki atdım. Əla mütəxəssis!', 5),
                const SizedBox(width: 16),
                _buildReviewCard('Nərmin M.', 'Proqramlar çox asan və anlaşılandı.', 5),
                const SizedBox(width: 16),
                _buildReviewCard('Taleh Ə.', 'Kütlə artımı üçün ən yaxşı seçim.', 4),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewCard(String name, String comment, int rating) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(name[0], style: AppTheme.heading(size: 16).copyWith(color: AppColors.primary)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTheme.label(size: 14, color: AppColors.textDark, weight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: List.generate(5, (index) => Icon(
                      Icons.star_rounded, 
                      color: index < rating ? const Color(0xFFFFB800) : Colors.grey[300], 
                      size: 14
                    )),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(comment, style: AppTheme.body(size: 13, color: Colors.grey[600]!).copyWith(height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildSubscriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Abunəlik Planları', style: AppTheme.heading(size: 18)),
        const SizedBox(height: 16),
        _buildToggle(),
        const SizedBox(height: 20),
        _buildPricingCard(
          title: 'Standart Plan',
          price: _isAnnually ? 79 * 12 * 0.8 : 79,
          features: ['Həftəlik diet planı', 'Video məşqlər', 'Gündə 5 sual'],
          isPremium: false,
        ),
        const SizedBox(height: 16),
        _buildPricingCard(
          title: 'Premium Plan',
          price: _isAnnually ? 129 * 12 * 0.8 : 129,
          features: ['Fərdi diet planı', 'Canlı dəstək', 'Prioritet cavab', 'Bədən analizi'],
          isPremium: true,
        ),
      ],
    );
  }

  Widget _buildToggle() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFE5E7EB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildToggleOption('Aylıq', false),
            _buildToggleOption('İllik -20%', true),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleOption(String text, bool targetAnnually) {
    final isActive = _isAnnually == targetAnnually;
    return GestureDetector(
      onTap: () => setState(() => _isAnnually = targetAnnually),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isActive ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))] : null,
        ),
        child: Text(
          text,
          style: AppTheme.label(
            size: 14,
            color: isActive ? Colors.black : Colors.grey[600]!,
            weight: isActive ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPricingCard({required String title, required double price, required List<String> features, required bool isPremium}) {
    return _AnimatedButton(
      onTap: () => _showSubscriptionBottomSheet(context, isPremium),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: isPremium ? Border.all(color: AppColors.primary, width: 2) : Border.all(color: Colors.grey[200]!, width: 1),
          boxShadow: [
            BoxShadow(
              color: isPremium ? AppColors.primary.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isPremium)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Ən çox seçilən', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: AppTheme.heading(size: 18).copyWith(color: isPremium ? AppColors.primary : AppColors.textDark)),
                Text('${price.toInt()} AZN', style: AppTheme.heading(size: 20)),
              ],
            ),
            const SizedBox(height: 16),
            ...features.map((f) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: isPremium ? AppColors.primary : Colors.grey[400], size: 18),
                  const SizedBox(width: 8),
                  Text(f, style: AppTheme.body(size: 14)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _AnimatedButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _AnimatedButton({required this.child, required this.onTap});
  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.92).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _opacity = Tween<double>(begin: 1.0, end: 0.8).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: FadeTransition(
        opacity: _opacity,
        child: ScaleTransition(scale: _scale, child: widget.child),
      ),
    );
  }
}
