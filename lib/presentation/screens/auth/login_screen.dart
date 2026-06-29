import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _signIn(Future<void> Function() action) async {
    await action();
    if (mounted && ref.read(authProvider).isAuthenticated) {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.background,
              AppColors.primary.withValues(alpha: 0.08),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                Text(AppStrings.appName, style: Theme.of(context).textTheme.displaySmall, textAlign: TextAlign.center)
                    .animate()
                    .fadeIn(),
                Text(
                  AppStrings.tagline,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 40),
                GlassCard(
                  child: Column(
                    children: [
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _passwordController,
                        decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)),
                        obscureText: true,
                      ),
                      const SizedBox(height: 20),
                      GradientButton(
                        label: 'Sign In',
                        isLoading: auth.isLoading,
                        onPressed: () => _signIn(
                          () => ref.read(authProvider.notifier).signInWithEmail(
                                _emailController.text,
                                _passwordController.text,
                              ),
                        ),
                      ),
                    ],
                  ),
                ).animate().slideY(begin: 0.1, duration: 400.ms),
                const SizedBox(height: 16),
                TextField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone (OTP stub)',
                    prefixIcon: Icon(Icons.phone_outlined),
                    filled: true,
                  ),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _signIn(
                    () => ref.read(authProvider.notifier).signInWithPhone(_phoneController.text),
                  ),
                  icon: const Icon(Icons.sms_outlined),
                  label: const Text('Continue with Phone OTP'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _signIn(ref.read(authProvider.notifier).signInWithGoogle),
                  icon: const Icon(Icons.g_mobiledata, size: 28),
                  label: const Text('Continue with Google'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final ok = await ref.read(authProvider.notifier).authenticateWithBiometrics();
                    if (ok && mounted) {
                      await _signIn(ref.read(authProvider.notifier).signInAsGuest);
                    }
                  },
                  icon: const Icon(Icons.fingerprint),
                  label: const Text('Biometric Sign In (stub)'),
                ),
                TextButton(
                  onPressed: () => _signIn(ref.read(authProvider.notifier).signInAsGuest),
                  child: const Text('Continue as Guest'),
                ),
                TextButton(
                  onPressed: () => context.push(AppRoutes.signup),
                  child: const Text('Create an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
