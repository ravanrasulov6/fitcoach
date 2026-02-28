import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/glass_container.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onLogout;
  const ProfileScreen({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFFF3F4F6), Color(0xFFF9FAFB)],
        ),
      ),
      child: Stack(
        children: [
          // Background accents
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
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              children: [
                _ProfileHeader(),
                const SizedBox(height: 32),
                _MenuSection(onLogout: onLogout),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFFE040FB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: const Center(
                child: Text('IR', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                child: const Icon(Icons.edit_rounded, color: Colors.white, size: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('İsrafil Rzabəyli', style: AppTheme.heading(size: 24)),
        const SizedBox(height: 4),
        Text('athlete@fitcoach.az', style: AppTheme.body(color: AppColors.textGrey, size: 15)),
        const SizedBox(height: 16),
        GlassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          borderRadius: 20,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium_rounded, color: Color(0xFFF59E0B), size: 18),
              const SizedBox(width: 8),
              Text('Premium Üzv', style: AppTheme.heading(size: 14, color: AppColors.textDark)),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuSection extends StatelessWidget {
  final VoidCallback onLogout;
  const _MenuSection({required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Hesab', style: AppTheme.heading(size: 18)),
        const SizedBox(height: 16),
        GlassContainer(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _MenuItem(
                icon: Icons.person_outline_rounded,
                title: 'Şəxsi Məlumatlar', // Will be localized later
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.personalInfo);
                },
              ),
              _MenuDivider(),
              _MenuItem(
                icon: Icons.fitness_center_rounded,
                title: 'Məşq Tarixçəsi',
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.workoutHistory);
                },
              ),
              _MenuDivider(),
              _MenuItem(
                icon: Icons.bar_chart_rounded,
                title: 'Statistika',
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.statistics);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('Digər', style: AppTheme.heading(size: 18)),
        const SizedBox(height: 16),
        GlassContainer(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _MenuItem(
                icon: Icons.card_membership_rounded,
                title: 'Abunəlik',
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.subscription);
                },
              ),
              _MenuDivider(),
              _MenuItem(
                icon: Icons.store_rounded,
                title: 'Mağaza',
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.marketplace);
                },
              ),
              _MenuDivider(),
              _MenuItem(
                icon: Icons.settings_rounded,
                title: 'Tənzimləmələr',
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.push(AppRouter.settings);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton.icon(
            onPressed: () {
              HapticFeedback.mediumImpact();
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  title: Text('Çıxış', style: AppTheme.heading(size: 20)),
                  content: Text('Hesabdan çıxmaq istədiyinizdən əminsiniz?', style: AppTheme.body(size: 15, color: AppColors.textDark)),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Ləğv et', style: AppTheme.body(size: 14, color: AppColors.textGrey, weight: FontWeight.w600)),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        onLogout();
                      },
                      child: const Text('Çıxış', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.logout_rounded, color: AppColors.error),
            label: Text('Hesabdan Çıx', style: AppTheme.heading(size: 16, color: AppColors.error)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.error, width: 1.5),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _MenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuItem({required this.icon, required this.title, required this.onTap});

  @override
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: _isPressed ? Colors.black.withValues(alpha: 0.02) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(widget.icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(widget.title, style: AppTheme.heading(size: 16)),
            ),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFFD1D5DB)),
          ],
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black.withValues(alpha: 0.05),
    );
  }
}
