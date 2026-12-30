import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 03 — Sign In Screen.
///
/// Matches `03 Login.png`, `03 Login · Light.png`, and `03 Login · Blue Glass.png`.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    final email = _emailController.text.trim();
    if (email.isNotEmpty) {
      ref.read(userProfileProvider.notifier).updateAuthInfo(email: email);
    }
    context.push(AppRoutes.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.go(AppRoutes.getStarted),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 18),
                      Text(
                        'WELCOME BACK',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.4,
                          color: glass.textAccent,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.6,
                          color: glass.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Pick up where you left off.',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: glass.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),

                      GlassTextField(
                        label: 'Email',
                        hint: 'you@example.com',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 16),

                      GlassTextField(
                        label: 'Password',
                        hint: '••••••••',
                        controller: _passwordController,
                        isPassword: true,
                        textInputAction: TextInputAction.done,
                      ),
                      const SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            final email = _emailController.text.trim();
                            if (email.isNotEmpty) {
                              ref.read(resetEmailProvider.notifier).state = email;
                            }
                            context.push(AppRoutes.forgotOtp);
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 4,
                            ),
                          ),
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: glass.textAccent,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      GlassButton(
                        label: 'Sign In',
                        showArrow: true,
                        onPressed: _signIn,
                      ),
                      const SizedBox(height: 18),

                      // Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: glass.dividerColor)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'or continue with',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: glass.textMuted,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: glass.dividerColor)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      GlassButton(
                        label: 'Continue with Google',
                        variant: GlassButtonVariant.secondary,
                        height: 50,
                        leading: const GoogleLogoIcon(size: 19),
                        onPressed: _signIn,
                      ),
                      const SizedBox(height: 12),

                      GlassButton(
                        label: 'Continue with Apple',
                        variant: GlassButtonVariant.secondary,
                        height: 50,
                        leading: Icon(
                          Icons.apple_rounded,
                          size: 22,
                          color: glass.textPrimary,
                        ),
                        onPressed: _signIn,
                      ),

                      const Spacer(),
                      const SizedBox(height: 24),

                      Center(
                        child: TextButton(
                          onPressed: () => context.push(AppRoutes.register),
                          child: Text(
                            'New here? Register',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: glass.textAccent,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
