import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_container.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _biometricsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Tənzimləmələr', style: AppTheme.heading(size: 20)),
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
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF3F4F6), Color(0xFFF9FAFB)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -50,
              left: -50,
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
                  _SectionTitle(title: 'Tətbiq Tənzimləmələri'),
                  GlassContainer(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _SettingsToggle(
                          icon: Icons.notifications_active_rounded,
                          title: 'Bildirişlər',
                          value: _notificationsEnabled,
                          onChanged: (v) {
                            HapticFeedback.selectionClick();
                            setState(() => _notificationsEnabled = v);
                          },
                        ),
                        _Divider(),
                        _SettingsToggle(
                          icon: Icons.dark_mode_rounded,
                          title: 'Gecə Rejimi',
                          value: _darkModeEnabled,
                          onChanged: (v) {
                            HapticFeedback.selectionClick();
                            setState(() => _darkModeEnabled = v);
                          },
                        ),
                        _Divider(),
                        _SettingsArrow(
                          icon: Icons.language_rounded,
                          title: 'Dil',
                          subtitle: 'Azərbaycanca',
                          onTap: () {
                            HapticFeedback.lightImpact();
                            // Language picker logic
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _SectionTitle(title: 'Təhlükəsizlik'),
                  GlassContainer(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _SettingsToggle(
                          icon: Icons.fingerprint_rounded,
                          title: 'Biometrik Giriş',
                          value: _biometricsEnabled,
                          onChanged: (v) {
                            HapticFeedback.selectionClick();
                            setState(() => _biometricsEnabled = v);
                          },
                        ),
                        _Divider(),
                        _SettingsArrow(
                          icon: Icons.lock_rounded,
                          title: 'Şifrəni Dəyiş',
                          onTap: () => HapticFeedback.lightImpact(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _SectionTitle(title: 'Dəstək və Məlumat'),
                  GlassContainer(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _SettingsArrow(
                          icon: Icons.help_outline_rounded,
                          title: 'Kömək Mərkəzi',
                          onTap: () => HapticFeedback.lightImpact(),
                        ),
                        _Divider(),
                        _SettingsArrow(
                          icon: Icons.privacy_tip_rounded,
                          title: 'Məxfilik Siyasəti',
                          onTap: () => HapticFeedback.lightImpact(),
                        ),
                        _Divider(),
                        _SettingsArrow(
                          icon: Icons.info_outline_rounded,
                          title: 'Haqqımızda',
                          subtitle: 'v2.1.0',
                          onTap: () => HapticFeedback.lightImpact(),
                        ),
                      ],
                    ),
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

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(title, style: AppTheme.heading(size: 16)),
    );
  }
}

class _SettingsToggle extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsToggle({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: AppTheme.heading(size: 16))),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SettingsArrow extends StatefulWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsArrow({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  State<_SettingsArrow> createState() => _SettingsArrowState();
}

class _SettingsArrowState extends State<_SettingsArrow> {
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
            Expanded(child: Text(widget.title, style: AppTheme.heading(size: 16))),
            if (widget.subtitle != null) ...[
              Text(widget.subtitle!, style: AppTheme.body(size: 14, color: AppColors.textGrey)),
              const SizedBox(width: 8),
            ],
            const Icon(Icons.chevron_right_rounded, color: Color(0xFFD1D5DB)),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black.withValues(alpha: 0.05),
    );
  }
}
