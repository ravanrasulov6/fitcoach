import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_container.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Statistika', style: AppTheme.heading(size: 20)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark),
          onPressed: () {
            HapticFeedback.lightImpact();
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFFF3F4F6), Color(0xFFF9FAFB)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.05),
                ),
              ),
            ),
            SafeArea(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  // Period Selector mock
                  Container(
                    height: 40,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Expanded(child: _PeriodTab(title: 'Həftə', isActive: true)),
                        Expanded(child: _PeriodTab(title: 'Ay', isActive: false)),
                        Expanded(child: _PeriodTab(title: 'İl', isActive: false)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Main Activity Chart Mock (Weekly)
                  GlassContainer(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Aktivlik', style: AppTheme.heading(size: 16)),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 200, // Increased to fit 160px bar + padding + text
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _Bar(day: 'B.E', height: 100, isToday: false),
                              _Bar(day: 'Ç.A', height: 140, isToday: false),
                              _Bar(day: 'Ç', height: 80, isToday: false),
                              _Bar(day: 'C.A', height: 160, isToday: true),
                              _Bar(day: 'C', height: 60, isToday: false),
                              _Bar(day: 'Ş', height: 120, isToday: false),
                              _Bar(day: 'B', height: 40, isToday: false),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Highlight Cards
                  Row(
                    children: [
                      Expanded(child: _HighlightCard(title: 'Yandırılıb', value: '2,450', unit: 'kkal', icon: Icons.local_fire_department_rounded, color: Colors.orange)),
                      const SizedBox(width: 16),
                      Expanded(child: _HighlightCard(title: 'Məşq', value: '5.2', unit: 'saat', icon: Icons.timer_rounded, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _HighlightCard(title: 'Hərəkət', value: '18', unit: 'növ', icon: Icons.fitness_center_rounded, color: const Color(0xFFE040FB))),
                      const SizedBox(width: 16),
                      Expanded(child: _HighlightCard(title: 'Davamlı', value: '4', unit: 'gün', icon: Icons.bolt_rounded, color: const Color(0xFFFBBF24))),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  final String title;
  final bool isActive;

  const _PeriodTab({required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.textGrey,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String day;
  final double height;
  final bool isToday;

  const _Bar({required this.day, required this.height, required this.isToday});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: height,
          decoration: BoxDecoration(
            color: isToday ? AppColors.primary : AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
            boxShadow: isToday ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: TextStyle(color: isToday ? AppColors.primary : AppColors.textGrey, fontSize: 12, fontWeight: isToday ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const _HighlightCard({
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 8),
              Text(title, style: AppTheme.body(size: 13, color: AppColors.textGrey)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: AppTheme.heading(size: 24)),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(unit, style: AppTheme.body(size: 12, color: AppColors.textGrey)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
