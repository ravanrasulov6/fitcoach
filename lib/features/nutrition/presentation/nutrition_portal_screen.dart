import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fitcoach_app/core/theme/app_theme.dart';

class NutritionPortalScreen extends StatelessWidget {
  const NutritionPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Qidalanma Seçimi',
          style: AppTheme.heading(size: 20).copyWith(fontWeight: FontWeight.w800),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            Expanded(
              child: _PortalCard(
                title: 'Günlük qida ratsionun',
                subtitle: 'Sağlam və fərdi qida planınız',
                imagePath: 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=800&auto=format&fit=crop', // Salad/healthy food
                onTap: () {
                  // Məlumat üçün: Bu düyməyə basıldıqda heç bir xüsusi animasiya olmadan adi dashboard 
                  // daxilindəki NutritionPlanScreen açılmalıdır. Amma bura ayrıca bir səhifədirsə, 
                  // oraya yönləndirməliyik. 
                  // athlete_dashboard daxilində state idarə edilirsə, callback vasitəsilə 
                  // yaxud yeni route ilə həll olunmalıdır.
                  // İlkin olaraq route "/nutrition" olaraq nəzərdə tutulur (NutritionPlanScreen)
                  context.push('/nutrition');
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _PortalCard(
                title: 'FitMarket',
                subtitle: 'NanoBanana Premium Supplements',
                imagePath: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?q=80&w=800&auto=format&fit=crop', // A stylized fitness/nutrition representation
                // Mükəmməl NanoBanana ikonunu bura asset kimi də əlavə edə bilərik gələcəkdə. Hazırda Unsplash ilə URL verdik.
                onTap: () {
                  // Fitmarket səhifəsinə xüsusi animasiya ilə keçid
                  context.push('/market');
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _PortalCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;

  const _PortalCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
  });

  @override
  State<_PortalCard> createState() => _PortalCardState();
}

class _PortalCardState extends State<_PortalCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );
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
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
            image: DecorationImage(
              image: NetworkImage(widget.imagePath),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              // Gradient Overlay for text readability
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.2),
                      Colors.black.withValues(alpha: 0.8),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.4, 0.7, 1.0],
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: AppTheme.heading(size: 28).copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.subtitle,
                      style: AppTheme.body(size: 15).copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          'Kəşf et',
                          style: AppTheme.label(size: 14).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
