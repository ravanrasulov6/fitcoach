import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../router/app_router.dart';

/// Qonaq rejimində ekranı blur edib "Giriş et" butonu göstərən overlay.
/// Fitts' Law: button thumb zone-da, ≥48px touch target.
class GuestLockOverlay extends StatelessWidget {
  final Widget child;
  final bool isGuest;

  const GuestLockOverlay({
    super.key,
    required this.child,
    required this.isGuest,
  });

  @override
  Widget build(BuildContext context) {
    if (!isGuest) return child;

    return Stack(
      children: [
        // Blurred content
        child,

        // Blur overlay
        Positioned.fill(
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: AppColors.guestOverlayBg),
            ),
          ),
        ),

        // CTA
        Positioned.fill(
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.lock_outline, color: AppColors.primary, size: 32),
                  ),
                  const SizedBox(height: 20),
                  Text('Premium Məzmun',
                      style: AppTheme.heading(size: 20)),
                  const SizedBox(height: 8),
                  Text('Bu sahəyə giriş üçün hesabınıza daxil olun',
                      textAlign: TextAlign.center,
                      style: AppTheme.body(size: 14, color: AppColors.textGrey)),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52, // ≥48px touch target
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRouter.login),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: Text('Giriş et',
                          style: AppTheme.heading(size: 16, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => context.go(AppRouter.login),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.divider),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text('Qeydiyyatdan keç',
                          style: AppTheme.body(size: 14, weight: FontWeight.w600, color: AppColors.textDark)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
