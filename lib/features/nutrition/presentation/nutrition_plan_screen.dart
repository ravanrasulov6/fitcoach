import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Nutrition Plan — Stitch dizaynı birebir.
/// Tarix strip, dairə progress, makro vizuallar, yemək kartları.
class NutritionPlanScreen extends StatefulWidget {
  const NutritionPlanScreen({super.key});

  @override
  State<NutritionPlanScreen> createState() => _NutritionPlanScreenState();
}

class _NutritionPlanScreenState extends State<NutritionPlanScreen> {
  int _selectedDay = 3; // Ç. 14

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Qidalanma Planı', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w800, fontSize: 20)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildDateStrip(),
            const SizedBox(height: 24),
            _buildProgressCircle(),
            const SizedBox(height: 24),
            _buildMacroCards(),
            const SizedBox(height: 24),
            _buildMealCards(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildDateStrip() {
    final days = ['B.e', 'Ç.a', 'Ç', 'C.a', 'C', 'Ş', 'B'];
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 7,
        itemBuilder: (_, i) {
          final isActive = i == _selectedDay;
          return GestureDetector(
            onTap: () => setState(() => _selectedDay = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 52,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: isActive
                    ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))]
                    : [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(days[i], style: TextStyle(color: isActive ? Colors.white70 : AppColors.textGrey, fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text('${11 + i}', style: TextStyle(color: isActive ? Colors.white : AppColors.textDark, fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressCircle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12)],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            height: 110,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 110,
                  height: 110,
                  child: CircularProgressIndicator(
                    value: 0.78,
                    strokeWidth: 10,
                    backgroundColor: AppColors.success.withValues(alpha: 0.15),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('78%', style: TextStyle(color: AppColors.textDark, fontSize: 28, fontWeight: FontWeight.w900)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Gün nəticəsi', style: TextStyle(color: AppColors.textDark, fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: AppColors.success, size: 18),
                    const SizedBox(width: 6),
                    Text('Hədəf daxilindədir', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w600, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 4),
                Text('1420 / 2000 kkal', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroCards() {
    final macros = [
      ('Zülal', '85g', 0.68, AppColors.primary, Icons.egg_alt),
      ('Yağ', '45g', 0.45, AppColors.success, Icons.water_drop),
      ('Karbo', '120g', 0.6, AppColors.error, Icons.grain),
      ('Su', '1.8L', 0.72, const Color(0xFF00BCD4), Icons.local_drink),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: macros.map((m) {
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
              ),
              child: Column(
                children: [
                  Icon(m.$5, color: m.$4, size: 22),
                  const SizedBox(height: 6),
                  Text(m.$2, style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w800, fontSize: 16)),
                  const SizedBox(height: 2),
                  Text(m.$1, style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: m.$3,
                      backgroundColor: m.$4.withValues(alpha: 0.15),
                      valueColor: AlwaysStoppedAnimation<Color>(m.$4),
                      minHeight: 5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMealCards() {
    final meals = [
      ('Səhər yeməyi', '420 kkal', 'TAMAMLANDI', AppColors.success, ['Yulaf sıyığı — 180 kkal', 'Yumurta — 140 kkal', 'Meyvə — 100 kkal']),
      ('Nahar', '580 kkal', 'LİMİT KEÇİLDİ', AppColors.error, ['Toyuq döşü — 250 kkal', 'Düyü — 220 kkal', 'Salat — 110 kkal']),
      ('Şam yeməyi', '420 kkal', 'GÖZLƏNIR', AppColors.textGrey, ['Balıq — 200 kkal', 'Tərəvəz — 120 kkal', 'Çörək — 100 kkal']),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Yemək Planı', style: TextStyle(color: AppColors.textDark, fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          ...meals.map((meal) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(meal.$1, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: meal.$4.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text(meal.$3, style: TextStyle(color: meal.$4, fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(meal.$2, style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 10),
                ...meal.$5.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Container(width: 5, height: 5, decoration: BoxDecoration(color: AppColors.textGrey, shape: BoxShape.circle)),
                      const SizedBox(width: 10),
                      Text(item, style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                    ],
                  ),
                )),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
