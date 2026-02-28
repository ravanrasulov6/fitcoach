import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Subscription — Stitch dizaynı birebir.
/// 3 plan kartı, PREMIUM aktiv, ödəniş ikonları.
class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedPlan = 1; // Premium default

  final _plans = const [
    _PlanData(
      name: 'BAŞLANĞIC',
      price: '19.99',
      period: 'ay',
      features: ['3 video / həftə', '1 məşqçi əlaqəsi', 'Əsas dashboard', 'E-poçt dəstəyi'],
      badge: null,
    ),
    _PlanData(
      name: 'PREMIUM',
      price: '59.99',
      period: 'ay',
      features: ['Limitsiz video', 'AI diyet planı', 'Gamification', 'Prioritet dəstək', 'Analitika paneli'],
      badge: 'ƏN MƏŞHUR',
    ),
    _PlanData(
      name: 'PROFESSIONAL',
      price: '99.99',
      period: 'ay',
      features: ['Premium + hamısı', 'Limitsiz idmançı', 'Batch video yüklə', 'Gəlir paneli', 'API access', 'Dedicated dəstək'],
      badge: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: AppColors.textDark), onPressed: () => Navigator.pop(context)),
        title: const Text('Abunəlik', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w800, fontSize: 20)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 8),
            // Plan cards
            ...List.generate(_plans.length, (i) => _buildPlanCard(i)),
            const SizedBox(height: 24),

            // Subscribe button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                  shadowColor: AppColors.primary.withValues(alpha: 0.3),
                ),
                child: const Text('ABUNƏ OL', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 1)),
              ),
            ),
            const SizedBox(height: 24),

            // Payment methods
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock, color: AppColors.textGrey, size: 16),
                const SizedBox(width: 6),
                Text('Təhlükəsiz Ödəniş', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPaymentIcon('VISA'),
                const SizedBox(width: 12),
                _buildPaymentIcon('MC'),
                const SizedBox(width: 12),
                _buildPaymentIcon('GPay'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(int index) {
    final plan = _plans[index];
    final isSelected = _selectedPlan == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedPlan = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.04),
              blurRadius: isSelected ? 16 : 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(plan.name, style: TextStyle(
                  color: isSelected ? AppColors.primary : AppColors.textDark,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  letterSpacing: 1,
                )),
                if (plan.badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                    child: Text(plan.badge!, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                  ),
                // Radio circle
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: isSelected ? AppColors.primary : const Color(0xFFD1D5DB), width: 2),
                    color: isSelected ? AppColors.primary : Colors.transparent,
                  ),
                  child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Price
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${plan.price} ₼', style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                )),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('/ ${plan.period}', style: TextStyle(color: AppColors.textGrey, fontSize: 14)),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Features
            ...plan.features.map((f) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: isSelected ? AppColors.primary : AppColors.success, size: 18),
                  const SizedBox(width: 10),
                  Flexible(child: Text(f, style: TextStyle(color: AppColors.textDark, fontSize: 14))),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentIcon(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Text(label, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 13)),
    );
  }
}

class _PlanData {
  final String name;
  final String price;
  final String period;
  final List<String> features;
  final String? badge;

  const _PlanData({
    required this.name,
    required this.price,
    required this.period,
    required this.features,
    this.badge,
  });
}
