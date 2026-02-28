import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import 'marketplace_screen.dart'; // To access ProductItem model

/// Product Details Screen
/// Applied @mobile-design:
/// - 48px+ touch targets
/// - Slivers for immersive mobile scroll
/// - Sticky bottom action bar
/// - Hero transitions
class ProductDetailsScreen extends StatefulWidget {
  final ProductItem product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool isFavorite = false;
  int quantity = 1;
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: _buildProductInfo(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 400.0,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12.0, top: 8.0, bottom: 8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
              )
            ]
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark, size: 20),
            onPressed: () => Navigator.pop(context),
            padding: EdgeInsets.zero, // 48x48 min touch target handled by wrapping Container
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12.0, top: 8.0, bottom: 8.0),
          child: Container(
            width: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              shape: BoxShape.circle,
              boxShadow: [
                 BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                )
              ]
            ),
            child: IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                child: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  key: ValueKey(isFavorite),
                  color: isFavorite ? Colors.red : AppColors.textDark,
                ),
              ),
              onPressed: () => setState(() => isFavorite = !isFavorite),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'product_image_${widget.product.id}',
          child: Container(
             width: double.infinity,
             color: AppColors.primaryLight,
             child: Image.network(
               widget.product.imageUrl,
               fit: BoxFit.cover,
               errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.fastfood_rounded, color: AppColors.primary, size: 40)
               ),
             ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category & Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Dietik Qida',
                  style: AppTheme.label(size: 12).copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 20),
                  const SizedBox(width: 4),
                  Text('4.8', style: AppTheme.heading(size: 14)),
                  const SizedBox(width: 4),
                  Text('(124 rəy)', style: AppTheme.body(size: 13, color: AppColors.textGrey)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Title
          Text(
            widget.product.name,
            style: AppTheme.heading(size: 24).copyWith(height: 1.2),
          ),
          const SizedBox(height: 16),
          
          // Price and Quantity
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${widget.product.price.toStringAsFixed(2)} ₼',
                style: AppTheme.heading(size: 28).copyWith(color: AppColors.primary),
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    _QuantityButton(
                      icon: Icons.remove_rounded,
                      onTap: () {
                        if (quantity > 1) setState(() => quantity--);
                      },
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        '$quantity',
                        textAlign: TextAlign.center,
                        style: AppTheme.heading(size: 18),
                      ),
                    ),
                    _QuantityButton(
                      icon: Icons.add_rounded,
                      onTap: () => setState(() => quantity++),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          
          // Description
          Text('Məhsul haqqında', style: AppTheme.heading(size: 18)),
          const SizedBox(height: 12),
          Text(
            widget.product.desc,
            style: AppTheme.body(size: 15).copyWith(height: 1.6, color: AppColors.textGrey),
          ),
          const SizedBox(height: 32),
          
          // Nutritional Info (Dietary specifics)
          Text('Qida Dəyəri (100q)', style: AppTheme.heading(size: 18)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
               _NutritionBadge(label: 'Kalori', value: '343 kcal', color: Color(0xFFFFF7E6), iconColor: Color(0xFFF59E0B)),
               _NutritionBadge(label: 'Zülal', value: '13 g', color: Color(0xFFE8F2FF), iconColor: Colors.blue),
               _NutritionBadge(label: 'Karbohidrat', value: '71 g', color: Color(0xFFF0FDF4), iconColor: Colors.green),
            ],
          ),
          const SizedBox(height: 40), // Spacing for bottom bar
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cəmi Tutar', style: AppTheme.body(size: 13, color: AppColors.textGrey)),
              const SizedBox(height: 4),
              Text(
                '${(widget.product.price * quantity).toStringAsFixed(2)} ₼',
                style: AppTheme.heading(size: 22).copyWith(color: AppColors.textDark),
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => isAdded = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Məhsul səbətə əlavə edildi!'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
                Future.delayed(const Duration(seconds: 2), () {
                  if (mounted) setState(() => isAdded = false);
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 56, // >= 48px Mobile Touch Target
                decoration: BoxDecoration(
                  color: isAdded ? AppColors.success : AppColors.primary,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: (isAdded ? AppColors.success : AppColors.primary).withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: isAdded
                      ? const Icon(Icons.check_circle_rounded, color: Colors.white, size: 28, key: ValueKey('added'))
                      : Text(
                          'Səbətə Əlavə Et',
                          key: const ValueKey('add'),
                          style: AppTheme.heading(size: 16).copyWith(color: Colors.white),
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 48, // 48px Touch Target
        height: 48,
        alignment: Alignment.center,
        child: Icon(icon, color: AppColors.textDark, size: 20),
      ),
    );
  }
}

class _NutritionBadge extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color iconColor;

  const _NutritionBadge({required this.label, required this.value, required this.color, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: AppTheme.label(size: 12).copyWith(color: AppColors.textGrey, fontWeight: FontWeight.normal)),
          const SizedBox(height: 4),
          Text(value, style: AppTheme.heading(size: 16).copyWith(color: iconColor)),
        ],
      ),
    );
  }
}
