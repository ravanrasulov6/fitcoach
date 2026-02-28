import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_router.dart';

/// RegisterScreen artıq LoginScreen-ə birləşdirilib.
/// Bu widget sadəcə LoginScreen-ə yönləndirir.
class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Redirect to login screen (register is now a tab there)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.go(AppRouter.login);
    });
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
