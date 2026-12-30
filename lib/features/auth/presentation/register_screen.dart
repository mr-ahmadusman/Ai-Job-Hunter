import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 04 — Create Account / Register Screen.
///
/// Matches `04 Register.png`, `04 Register · Light.png`, and `04 Register · Blue Glass.png`.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _createAccount() {
    ref.read(userProfileProvider.notifier).updateAuthInfo(
          name: _nameController.text,
          email: _emailController.text,
        );
    context.push(AppRoutes.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () => context.pop(),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                'NEW ACCOUNT',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: glass.textAccent,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Create your account',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Start with your name and email.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 18),

              GlassTextField(
                label: 'Name',
                hint: 'Jane Doe',
                controller: _nameController,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              GlassTextField(
                label: 'Email',
                hint: 'jane@example.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              GlassTextField(
                label: 'Password',
                hint: '••••••••',
                controller: _passwordController,
                isPassword: true,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              GlassTextField(
                label: 'Confirm Password',
                hint: '••••••••',
                controller: _confirmController,
                isPassword: true,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 14),

              // Terms checkbox row
              GestureDetector(
                onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: _acceptedTerms ? glass.accent : glass.inputFill,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: _acceptedTerms
                              ? glass.accent
                              : glass.borderSpecular,
                          width: 1.2,
                        ),
                      ),
                      child: _acceptedTerms
                          ? const Icon(
                              Icons.check_rounded,
                              size: 15,
                              color: Colors.white,
                            )
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'I agree to the Terms of Service and Privacy Policy.',
                        style: TextStyle(
                          fontSize: 12.8,
                          color: glass.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              GlassButton(
                label: 'Create Account',
                showArrow: true,
                onPressed: _createAccount,
              ),
              const SizedBox(height: 16),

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
              const SizedBox(height: 14),

              GlassButton(
                label: 'Continue with Google',
                variant: GlassButtonVariant.secondary,
                height: 48,
                leading: const GoogleLogoIcon(size: 19),
                onPressed: _createAccount,
              ),
              const SizedBox(height: 10),

              GlassButton(
                label: 'Continue with Apple',
                variant: GlassButtonVariant.secondary,
                height: 48,
                leading: Icon(
                  Icons.apple_rounded,
                  size: 22,
                  color: glass.textPrimary,
                ),
                onPressed: _createAccount,
              ),
              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => context.pop(),
                    child: Text(
                      'Back to Login',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: glass.textAccent,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.push(AppRoutes.forgotOtp),
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: glass.textAccent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
