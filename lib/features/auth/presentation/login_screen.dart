import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../provider/auth_provider.dart';

/// Login + Register ekranı — Stitch dizaynı.
/// Ağ kart, İdmançı/Məşqçi toggle, Daxil ol/Qeydiyyat tab, sosial login.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  String _selectedRole = 'athlete';
  bool _isLoginMode = true;

  // Video Background
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    _videoController = VideoPlayerController.asset('assets/videos/onboarding_2.mp4');
    await _videoController!.initialize();
    _videoController!.setVolume(0);
    _videoController!.setLooping(true);
    _videoController!.play();

    if (mounted) {
      setState(() => _isVideoInitialized = true);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showSnackBar(AppStrings.fillAllFields);
      return;
    }

    if (!_isLoginMode && _nameController.text.trim().isEmpty) {
      _showSnackBar(AppStrings.fillAllFields);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final authRepo = ref.read(authRepositoryProvider);

      if (_isLoginMode) {
        await authRepo.signInWithEmail(email, password);
        if (mounted) {
          _showSnackBar(AppStrings.loginSuccess);
          context.go(AppRouter.dashboard);
        }
      } else {
        await authRepo.signUpWithEmail(
          email: email,
          password: password,
          fullName: _nameController.text.trim(),
          role: _selectedRole,
        );
        if (mounted) {
          _showSnackBar(AppStrings.registerSuccess);
          context.go(AppRouter.dashboard);
        }
      }
    } catch (e) {
      if (mounted) _showSnackBar('Xəta: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.light().copyWith(
        colorScheme: ColorScheme.light(primary: AppColors.primary),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),
        body: Stack(
          children: [
            // Video Background
            if (_isVideoInitialized && _videoController != null)
              SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _videoController!.value.size.width,
                    height: _videoController!.value.size.height,
                    child: VideoPlayer(_videoController!),
                  ),
                ),
              )
            else
              Container(color: const Color(0xFF0D1B2A)),

            // Dark Glassmorphism Overlay
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),

            // Foreground Content
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 420),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95), // Slight transparency for premium feel
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 40,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Icons.fitness_center, color: AppColors.primary, size: 30),
                    ),
                    const SizedBox(height: 10),
                    const Text('FitCoach',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1A1A2E))),
                    const SizedBox(height: 20),

                    // Role toggle
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        children: [
                          _buildRoleTab('İdmançı', 'athlete'),
                          _buildRoleTab('Məşqçi', 'coach'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Action tabs
                    Row(
                      children: [
                        _buildActionTab('Daxil ol', true),
                        const SizedBox(width: 20),
                        _buildActionTab('Qeydiyyat', false),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Name field (register only)
                    if (!_isLoginMode) ...[
                      _input(_nameController, 'Ad Soyad', Icons.person_outline),
                      const SizedBox(height: 12),
                    ],

                    // Email
                    _input(_emailController, 'E-poçt ünvanı', Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress),
                    const SizedBox(height: 12),

                    // Password
                    _input(_passwordController, 'Şifrə', Icons.lock_outline, isPassword: true),

                    if (_isLoginMode)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text('Şifrəni unutmusunuz?',
                              style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600)),
                        ),
                      )
                    else
                      const SizedBox(height: 16),

                    const SizedBox(height: 8),

                    // Submit
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 22, width: 22,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _isLoginMode ? 'Daxil ol' : 'Qeydiyyatdan keç',
                                    style: const TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Divider
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 14),
                          child: Text('və ya', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
                        ),
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Social
                    Row(
                      children: [
                        Expanded(child: _socialBtn('Google', Icons.g_mobiledata)),
                        const SizedBox(width: 12),
                        Expanded(child: _socialBtn('Apple', Icons.apple)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Guest
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('${AppRouter.dashboard}?guest=true'),
                        icon: const Icon(Icons.visibility_outlined, color: AppColors.textGrey, size: 20),
                        label: const Text('Qonaq olaraq bax',
                            style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600, fontSize: 14)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.grey.shade300),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate()
               .fade(duration: 800.ms, curve: Curves.easeOut)
               .slideY(begin: 0.1, end: 0, duration: 800.ms, curve: Curves.easeOutCubic)
               .flip(begin: -0.05, end: 0, duration: 1000.ms, curve: Curves.easeOutCubic, perspective: 0.001),
            ),
          ),
        ),
      ],
      ),
        bottomNavigationBar: Container(
          color: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: const SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('FitCoach İcması  ', style: TextStyle(color: Colors.white, fontSize: 13)),
                Text('• Limitlərinizi aşın',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleTab(String label, String role) {
    final isActive = _selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: isActive ? [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6)] : null,
          ),
          child: Center(
            child: Text(label,
                style: TextStyle(
                    color: isActive ? const Color(0xFF1A1A2E) : const Color(0xFF9CA3AF),
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 14)),
          ),
        ),
      ),
    );
  }

  Widget _buildActionTab(String label, bool isLogin) {
    final isActive = _isLoginMode == isLogin;
    return GestureDetector(
      onTap: () => setState(() => _isLoginMode = isLogin),
      child: Column(
        children: [
          Text(label,
              style: TextStyle(
                  color: isActive ? AppColors.primary : const Color(0xFF9CA3AF),
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 14)),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 3,
            width: isActive ? 36 : 0,
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
          ),
        ],
      ),
    );
  }

  Widget _input(TextEditingController controller, String hint, IconData icon,
      {TextInputType keyboardType = TextInputType.text, bool isPassword = false}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword && _obscurePassword,
      style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFB0B0B8)),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        prefixIcon: Icon(icon, color: const Color(0xFF9CA3AF), size: 20),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                    _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: const Color(0xFF9CA3AF),
                    size: 20),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              )
            : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _socialBtn(String label, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 24, color: const Color(0xFF1A1A2E)),
      label: Text(label, style: const TextStyle(color: Color(0xFF1A1A2E), fontWeight: FontWeight.w500)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
