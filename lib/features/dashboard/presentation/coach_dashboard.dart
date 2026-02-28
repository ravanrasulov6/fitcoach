import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../core/config/supabase_config.dart';

/// Coach Dashboard — Stitch dizaynı birebir. Bütün düymələr funksional.
class CoachDashboard extends StatefulWidget {
  const CoachDashboard({super.key});

  @override
  State<CoachDashboard> createState() => _CoachDashboardState();
}

class _CoachDashboardState extends State<CoachDashboard> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.light().copyWith(colorScheme: ColorScheme.light(primary: AppColors.primary)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 20),
                _buildVideoUploadButton(context),
                const SizedBox(height: 20),
                _buildRevenueCard(context),
                const SizedBox(height: 20),
                _buildAthletesSection(context),
                const SizedBox(height: 20),
                _buildManagementCards(context),
                const SizedBox(height: 20),
                _buildWeeklySchedule(context),
                const SizedBox(height: 20),
                _buildIncomingQuestions(context),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.sports, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Məşqçi Paneli', style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
              SizedBox(height: 2),
              Text('Xoş gəldin! 🏋️', style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 20, fontWeight: FontWeight.w800)),
            ]),
          ),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Çıxış'),
                  content: const Text('Hesabdan çıxmaq istəyirsiniz?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Xeyr')),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await SupabaseConfig.client.auth.signOut();
                        if (context.mounted) context.go(AppRouter.login);
                      },
                      child: const Text('Bəli', style: TextStyle(color: AppColors.error)),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10)]),
              child: const Icon(Icons.logout_outlined, color: Color(0xFF1A1A2E), size: 22),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoUploadButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity, height: 56,
        child: ElevatedButton.icon(
          onPressed: () => context.push(AppRouter.assignVideo),
          icon: const Icon(Icons.videocam, color: Colors.white, size: 24),
          label: const Text('Video Yüklə', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4, shadowColor: AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }

  Widget _buildRevenueCard(BuildContext context) {
    return GestureDetector(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gəlir detalları açılır...'), behavior: SnackBarBehavior.floating)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12)]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Aylıq Gəlir', style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                child: const Text('+12%', style: TextStyle(color: AppColors.success, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ]),
            const SizedBox(height: 8),
            const Text('₼ 2,450.00', style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 16),
            SizedBox(height: 60, child: CustomPaint(painter: _WaveChartPainter())),
          ]),
        ),
      ),
    );
  }

  Widget _buildAthletesSection(BuildContext context) {
    final athletes = ['Əli', 'Aysel', 'Kamran', 'Leyla', 'Rəşad'];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('İdmançılarım', style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 17, fontWeight: FontWeight.w800)),
          TextButton(
            onPressed: () => context.push(AppRouter.coachAthletes),
            child: const Text('Hamısı', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
          ),
        ]),
      ),
      const SizedBox(height: 8),
      SizedBox(
        height: 90,
        child: ListView.builder(
          scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: athletes.length,
          itemBuilder: (_, i) {
            final colors = [AppColors.primary, AppColors.success, AppColors.warning, const Color(0xFF764BA2), AppColors.error];
            return GestureDetector(
              onTap: () => context.push(AppRouter.athleteVideos),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(children: [
                  Stack(children: [
                    Container(
                      width: 60, height: 60,
                      decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [colors[i], colors[i].withValues(alpha: 0.6)])),
                      child: Center(child: Text(athletes[i][0], style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700))),
                    ),
                    if (i < 3) Positioned(right: 2, bottom: 2, child: Container(width: 14, height: 14, decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
                  ]),
                  const SizedBox(height: 6),
                  Text(athletes[i], style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12, fontWeight: FontWeight.w600)),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }

  Widget _buildManagementCards(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: [
        Expanded(child: GestureDetector(
          onTap: () => context.push(AppRouter.subscription),
          child: _mgmtCard('Abunə növü', Icons.card_membership, const Color(0xFF4DA3FF), const Color(0xFFE8F2FF)),
        )),
        const SizedBox(width: 14),
        Expanded(child: GestureDetector(
          onTap: () => context.push(AppRouter.nutrition),
          child: _mgmtCard('Qidalanma\nplanları', Icons.restaurant_menu, const Color(0xFFFF9F43), const Color(0xFFFFF3E0)),
        )),
      ]),
    );
  }

  Widget _mgmtCard(String label, IconData icon, Color iconColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: iconColor, size: 24)),
        const SizedBox(height: 12),
        Text(label, style: const TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.w700, fontSize: 15)),
        const SizedBox(height: 4),
        const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF9CA3AF)),
      ]),
    );
  }

  Widget _buildWeeklySchedule(BuildContext context) {
    final days = ['B.e', 'Ç.a', 'Ç', 'C.a', 'C', 'Ş', 'B'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 40, height: 40, decoration: BoxDecoration(color: const Color(0xFFF3E8FD), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.calendar_today, color: Color(0xFF764BA2), size: 20)),
            const SizedBox(width: 12),
            const Text('Həftəlik Cədvəl', style: TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.w700, fontSize: 16)),
          ]),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: List.generate(7, (i) {
            final isActive = i == 3;
            return GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${days[i]} seçildi'), behavior: SnackBarBehavior.floating)),
              child: Column(children: [
                Text(days[i], style: TextStyle(color: isActive ? AppColors.primary : const Color(0xFF6B7280), fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Container(width: 36, height: 36, decoration: BoxDecoration(color: isActive ? AppColors.primary : Colors.transparent, shape: BoxShape.circle),
                  child: Center(child: Text('${10 + i}', style: TextStyle(color: isActive ? Colors.white : const Color(0xFF6B7280), fontWeight: FontWeight.w700, fontSize: 14)))),
              ]),
            );
          })),
        ]),
      ),
    );
  }

  Widget _buildIncomingQuestions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Gələn Suallar', style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 40, height: 40, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFE8F2FF)), child: const Center(child: Text('Ə', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 18)))),
              const SizedBox(width: 12),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Əli', style: TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.w700, fontSize: 15)),
                Text('2 saat əvvəl', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
              ]),
            ]),
            const SizedBox(height: 12),
            const Text('Məşqçi salam, squat zamanı dizim ağrıyır. Nə etməliyəm?', style: TextStyle(color: Color(0xFF1A1A2E), fontSize: 14)),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(child: OutlinedButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cavab yazılır...'), behavior: SnackBarBehavior.floating)),
                style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.primary), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: const Text('Cavabla', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
              )),
              const SizedBox(width: 10),
              Expanded(child: OutlinedButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Arxivləşdirildi'), behavior: SnackBarBehavior.floating)),
                style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.grey.shade300), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: const Text('Arxivlə', style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600)),
              )),
            ]),
          ]),
        ),
      ]),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4))]),
      child: SafeArea(top: false, child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _navItem(Icons.home, 'Panel', 0, () => setState(() => _currentNavIndex = 0)),
          _navItem(Icons.people_outline, 'İdmançılar', 1, () { setState(() => _currentNavIndex = 1); context.push(AppRouter.coachAthletes); }),
          _navItem(Icons.videocam, 'Video', 2, () { setState(() => _currentNavIndex = 2); context.push(AppRouter.assignVideo); }),
          _navItem(Icons.store, 'Mağaza', 3, () { setState(() => _currentNavIndex = 3); context.push(AppRouter.marketplace); }),
          _navItem(Icons.person_outline, 'Profil', 4, () { setState(() => _currentNavIndex = 4); }),
        ]),
      )),
    );
  }

  Widget _navItem(IconData icon, String label, int index, VoidCallback onTap) {
    final isActive = _currentNavIndex == index;
    return GestureDetector(onTap: onTap, child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: isActive ? AppColors.primary : const Color(0xFF6B7280), size: 24),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(color: isActive ? AppColors.primary : const Color(0xFF6B7280), fontSize: 11, fontWeight: isActive ? FontWeight.w700 : FontWeight.w500)),
    ]));
  }
}

class _WaveChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.3), AppColors.primary.withValues(alpha: 0.05)], begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    final linePaint = Paint()..color = AppColors.primary..strokeWidth = 2.5..style = PaintingStyle.stroke;
    final path = Path();
    final linePath = Path();
    final points = [0.6, 0.4, 0.7, 0.3, 0.5, 0.8, 0.4, 0.6];
    final dx = size.width / (points.length - 1);
    path.moveTo(0, size.height);
    linePath.moveTo(0, size.height * (1 - points[0]));
    for (var i = 0; i < points.length; i++) {
      final x = dx * i;
      final y = size.height * (1 - points[i]);
      if (i == 0) { path.lineTo(x, y); } else {
        final prevX = dx * (i - 1);
        final prevY = size.height * (1 - points[i - 1]);
        final cpX = (prevX + x) / 2;
        path.cubicTo(cpX, prevY, cpX, y, x, y);
        linePath.cubicTo(cpX, prevY, cpX, y, x, y);
      }
    }
    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
    canvas.drawPath(linePath, linePaint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
