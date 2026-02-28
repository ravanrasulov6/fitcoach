import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import 'product_details_screen.dart';

/// Refactored MarketplaceScreen
/// Applied @clean-code (Extracted widgets) and @mobile-design (48px+ touch targets, GridView optimization)
class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(height: 16),
            _MarketSearchBar(),
            SizedBox(height: 20),
            _MarketPromoBanner(),
            SizedBox(height: 24),
            _CategoryGrid(),
            SizedBox(height: 24),
            _ProductGrid(),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark, size: 20),
        onPressed: () => Navigator.pop(context),
        padding: const EdgeInsets.all(12), // 48x48 min touch target
      ),
      title: Text('FitMarket', style: AppTheme.heading(size: 20).copyWith(fontWeight: FontWeight.w800)),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.textDark),
          padding: const EdgeInsets.all(12),
          onPressed: () {},
        )
      ],
    );
  }
}

class _MarketSearchBar extends StatelessWidget {
  const _MarketSearchBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 56, // >= 48px
        decoration: BoxDecoration(
          color: Colors.white, // Ensure white background
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 12),
              child: Icon(Icons.search_rounded, color: AppColors.textGrey, size: 24),
            ),
            Expanded(
              child: TextField(
                style: AppTheme.body(size: 15, color: AppColors.textDark),
                decoration: InputDecoration(
                  hintText: 'NanoBanana, Dietik qida...',
                  hintStyle: AppTheme.body(size: 15, color: AppColors.textGrey),
                  border: InputBorder.none,
                  filled: true,
                  fillColor: Colors.white, // Explicit white color
                  contentPadding: const EdgeInsets.symmetric(vertical: 18),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {},
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 56, // Large touch target
                height: 56,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(16), bottomRight: Radius.circular(16)),
                ),
                child: const Icon(Icons.tune_rounded, color: AppColors.primary, size: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MarketPromoBanner extends StatelessWidget {
  const _MarketPromoBanner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(
            image: const NetworkImage('https://images.unsplash.com/photo-1607083206968-13611e3d76db?q=80&w=800&auto=format&fit=crop'), // Discount/Sale themed image
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.4), BlendMode.darken),
          ),
          boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 16, offset: const Offset(0, 8))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Endirim var!', style: AppTheme.heading(size: 20).copyWith(color: Colors.white, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text('Bütün dietik qidalara 20% endirim', style: AppTheme.body(size: 13).copyWith(color: Colors.white70)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                child: Text('Kəşf et', style: AppTheme.label(size: 13).copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('Dietik Qida', Icons.spa_rounded, const Color(0xFFFFF7E6), const Color(0xFFF59E0B)),
      ('Proteinlər', Icons.sports_bar_rounded, const Color(0xFFE8F2FF), AppColors.primary),
      ('Vitaminlər', Icons.medication_liquid_rounded, const Color(0xFFF0FDF4), AppColors.success),
      ('Avadanlıq', Icons.fitness_center_rounded, const Color(0xFFF3E8FD), const Color(0xFF764BA2)),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Kateqoriyalar', style: AppTheme.heading(size: 18)),
          const SizedBox(height: 16),
          Row(
            children: categories.map((cat) {
              return Expanded(
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: cat.$3,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Icon(cat.$2, color: cat.$4, size: 28),
                        const SizedBox(height: 10),
                        Text(cat.$1, style: AppTheme.label(size: 11).copyWith(color: AppColors.textDark, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// Data model for products to pass around easily
class ProductItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String desc;

  ProductItem({required this.id, required this.name, required this.price, required this.imageUrl, required this.desc});
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid();

  @override
  Widget build(BuildContext context) {
    final products = [
      ProductItem(
        id: 'p1',
        name: 'Dietik Qarabaşaq (Qreçka) 800q', 
        price: 4.50, 
        imageUrl: 'https://picsum.photos/id/429/600/600', // Grain texture
        desc: 'Yüksək lifli və zülallı tam taxıllı pəhriz üçün ideal qarabaşaq. Qlütensiz və qidalandırıcı.',
      ),
      ProductItem(
        id: 'p2',
        name: 'Şəkərsiz Fıstıq Əzməsi 350q', 
        price: 12.90, 
        imageUrl: 'https://picsum.photos/id/102/600/600', // Berries/Jam vibe
        desc: '100% təbii qovrulmuş fıstıqdan hazırlanıb. Şəkərsiz, duzsuz, təmiz vegan məhsul. Səhər yeməyi üçün əla seçimdir.',
      ),
      ProductItem(
        id: 'p3',
        name: 'Orqanik Chia Toxumu 200q', 
        price: 8.50, 
        imageUrl: 'https://picsum.photos/id/1080/600/600', // Seeds like texture
        desc: 'Omega-3 və lif baxımından zəngin chia toxumları. Smoothielər və dietik desertlər üçün toxlandırıcı əlavə.',
      ),
      ProductItem(
        id: 'p4',
        name: 'Tam Buğda Düyü Qaleti (Rice Cake)', 
        price: 3.20, 
        imageUrl: 'https://picsum.photos/id/835/600/600', // Bread/Cake like texture
        desc: 'Aşağı kalorili və xırtıldayan düyü qaletləri. Çörək əvəzinə yüngül qəlyanaltı kimi ideal.',
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Populyar Dietik Qidalar', style: AppTheme.heading(size: 18)),
              Text('Hamısına bax', style: AppTheme.label(size: 14).copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.72, // Ajusted for text
            ),
            itemCount: products.length,
            itemBuilder: (_, i) {
              return _ProductCard(product: products[i]);
            },
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final ProductItem product;

  const _ProductCard({required this.product});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool isFavorite = false;
  bool isInCart = false;

  void _navigateToDetails() {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(
            opacity: animation,
            child: ProductDetailsScreen(product: widget.product),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _navigateToDetails,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Area
            Expanded(
              child: Stack(
                fit: StackFit.expand, // Ensures the stack takes full available area
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Hero(
                      tag: 'product_image_${widget.product.id}',
                      child: Container(
                        width: double.infinity,
                        height: double.infinity, // forces image to take all expanded space uniformly
                        color: AppColors.primaryLight,
                        child: Image.network(
                          widget.product.imageUrl, 
                          width: double.infinity, 
                          height: double.infinity,
                          fit: BoxFit.cover, // ensure it covers the area exactly
                          errorBuilder: (context, error, stackTrace) => const Center(
                             child: Icon(Icons.fastfood_rounded, color: AppColors.primary, size: 40)
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        width: 36, 
                        height: 36,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6)]),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                          child: Icon(
                            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, 
                            key: ValueKey(isFavorite),
                            color: isFavorite ? Colors.red : AppColors.textGrey, 
                            size: 18
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details Area
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTheme.heading(size: 14).copyWith(height: 1.2)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${widget.product.price.toStringAsFixed(2)} ₼', style: AppTheme.heading(size: 15).copyWith(color: AppColors.primary)),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isInCart = true;
                          });
                          Future.delayed(const Duration(seconds: 1), () {
                            if(mounted) {
                               setState(() {
                                isInCart = false;
                               });
                            }
                          });
                        }, // Add to cart action
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isInCart ? AppColors.success : AppColors.primary, 
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: AnimatedSwitcher(
                             duration: const Duration(milliseconds: 200),
                             child: Icon(
                               isInCart ? Icons.check_rounded : Icons.add_rounded, 
                               key: ValueKey(isInCart),
                               color: Colors.white, 
                               size: 20
                             ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
