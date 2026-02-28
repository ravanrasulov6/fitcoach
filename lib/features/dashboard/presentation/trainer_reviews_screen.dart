import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/app_colors.dart';

class TrainerReviewsScreen extends StatelessWidget {
  const TrainerReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy review data for demonstration
    final List<Map<String, dynamic>> reviews = [
      {'name': 'Elgiz R.', 'comment': '4 ayda 15kg çəki atdım. Əla mütəxəssis!', 'rating': 5, 'date': '12 Fevral 2026'},
      {'name': 'Nərmin M.', 'comment': 'Proqramlar çox asan və anlaşılandı.', 'rating': 5, 'date': '05 Fevral 2026'},
      {'name': 'Taleh Ə.', 'comment': 'Kütlə artımı üçün ən yaxşı seçim.', 'rating': 4, 'date': '28 Yanvar 2026'},
      {'name': 'Aygün Q.', 'comment': 'Məşqlər çox maraqlıdır, yorulmuram.', 'rating': 5, 'date': '20 Yanvar 2026'},
      {'name': 'Samir H.', 'comment': 'Bəzən cavablar bir az gecikir, amma proqram mükəmməldir.', 'rating': 4, 'date': '15 Yanvar 2026'},
      {'name': 'Leyla M.', 'comment': 'Qidalanma proqramı çox dadlı və effektivdir, heç vaxt ac qalmıram.', 'rating': 5, 'date': '02 Yanvar 2026'},
      {'name': 'Ramin B.', 'comment': 'Onurğa əyriliyimi düzəltməkdə çox kömək oldu. Duruşum xeyli düzəldi. Təşəkkürlər!', 'rating': 5, 'date': '18 Dekabr 2025'},
      {'name': 'Kənan V.', 'comment': 'Tövsiyə edirəm.', 'rating': 4, 'date': '10 Dekabr 2025'},
      {'name': 'Səbinə F.', 'comment': 'Sizin sayənizdə motivasiyamı heç vaxt itirmədim, çox təşəkkürlər!', 'rating': 5, 'date': '05 Dekabr 2025'},
      {'name': 'Camal A.', 'comment': 'Peşəkarlığı öz sözünü deyir.', 'rating': 5, 'date': '22 Noyabr 2025'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
        ),
        title: Text('Yorumlar', style: AppTheme.heading(size: 18)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        itemCount: reviews.length,
        itemBuilder: (context, index) {
          final review = reviews[index];
          return _buildReviewListCard(
            review['name'] as String,
            review['comment'] as String,
            review['rating'] as int,
            review['date'] as String,
          );
        },
      ),
    );
  }

  Widget _buildReviewListCard(String name, String comment, int rating, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(name[0], style: AppTheme.heading(size: 18).copyWith(color: AppColors.primary)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTheme.label(size: 15, color: AppColors.textDark, weight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Row(
                      children: List.generate(5, (index) => Icon(
                        Icons.star_rounded, 
                        color: index < rating ? const Color(0xFFFFB800) : Colors.grey[300], 
                        size: 16
                      )),
                    ),
                  ],
                ),
              ),
              Text(date, style: AppTheme.label(size: 12, color: Colors.grey[500]!)),
            ],
          ),
          const SizedBox(height: 16),
          Text(comment, style: AppTheme.body(size: 14, color: Colors.grey[600]!).copyWith(height: 1.5)),
        ],
      ),
    );
  }
}
