import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/app_state_provider.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 05 — Forgot Password & 6-Digit OTP Verification.
///
/// Matches:
/// - Step 1/2: `05 Forgot OTP.png`
/// - Step 2/2: `05 Forgot OTP · Verify code.png`
class ForgotOtpScreen extends ConsumerStatefulWidget {
  const ForgotOtpScreen({super.key});

  @override
  ConsumerState<ForgotOtpScreen> createState() => _ForgotOtpScreenState();
}

class _ForgotOtpScreenState extends ConsumerState<ForgotOtpScreen> {
  static const _otpLength = 6;

  late final TextEditingController _emailController;
  late final List<TextEditingController> _otpControllers;
  late final List<FocusNode> _otpFocusNodes;
  int _step = 0; // 0 = enter email, 1 = verify 6-digit code

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(
      text: ref.read(resetEmailProvider),
    );
    _otpControllers = List.generate(_otpLength, (_) => TextEditingController());
    _otpFocusNodes = List.generate(_otpLength, (_) => FocusNode());
  }

  @override
  void dispose() {
    _emailController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _sendCode() {
    final email = _emailController.text.trim();
    if (email.isNotEmpty) {
      ref.read(resetEmailProvider.notifier).state = email;
    }
    setState(() => _step = 1);
    Future.delayed(const Duration(milliseconds: 220), () {
      if (mounted) _otpFocusNodes.first.requestFocus();
    });
  }

  void _fillSampleCode() {
    const sample = '482910';
    for (var i = 0; i < _otpLength; i++) {
      _otpControllers[i].text = sample[i];
    }
    setState(() {});
  }

  void _verifyCode() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Verification successful! You can continue setting up.'),
      ),
    );
    context.push(AppRoutes.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final email = _emailController.text.trim().isEmpty
        ? 'jane@example.com'
        : _emailController.text.trim();

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: () {
          if (_step == 1) {
            setState(() => _step = 0);
          } else {
            context.pop();
          }
        },
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: _step == 0
                ? _buildEmailStep(glass)
                : _buildVerifyStep(glass, email),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailStep(AppThemeColors glass) {
    return Column(
      key: const ValueKey('step_email'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        GlassCard(
          width: 62,
          height: 62,
          borderRadius: 18,
          padding: EdgeInsets.zero,
          child: Center(
            child: Icon(
              Icons.mail_outline_rounded,
              size: 28,
              color: glass.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'STEP 1 / 2',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: glass.textAccent,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Reset your password',
          style: TextStyle(
            fontSize: 31,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.6,
            color: glass.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Enter your account email and we'll send you a verification code.",
          style: TextStyle(
            fontSize: 14.5,
            height: 1.45,
            color: glass.textSecondary,
          ),
        ),
        const SizedBox(height: 24),

        GlassCard(
          borderRadius: 22,
          padding: const EdgeInsets.all(18),
          child: GlassTextField(
            label: 'Email address',
            hint: 'jane@example.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            suffixIcon: Icon(
              Icons.mail_outline_rounded,
              size: 19,
              color: glass.iconMuted,
            ),
          ),
        ),

        const Spacer(),
        GlassButton(
          label: 'Send Code',
          showArrow: true,
          onPressed: _sendCode,
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Back to Login',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: glass.textAccent,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildVerifyStep(AppThemeColors glass, String email) {
    return Column(
      key: const ValueKey('step_verify'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        GlassCard(
          width: 62,
          height: 62,
          borderRadius: 18,
          padding: EdgeInsets.zero,
          child: Center(
            child: Icon(
              Icons.lock_outline_rounded,
              size: 28,
              color: glass.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'STEP 2 / 2',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.4,
            color: glass.textAccent,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Verify your email',
          style: TextStyle(
            fontSize: 31,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.6,
            color: glass.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Enter the 6-digit code sent to $email.',
          style: TextStyle(
            fontSize: 14.5,
            height: 1.45,
            color: glass.textSecondary,
          ),
        ),
        const SizedBox(height: 24),

        GlassCard(
          borderRadius: 22,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VERIFICATION CODE',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_otpLength, (index) {
                  return SizedBox(
                    width: 44,
                    height: 52,
                    child: Container(
                      decoration: BoxDecoration(
                        color: glass.inputFill,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _otpFocusNodes[index].hasFocus
                              ? glass.borderFocus
                              : glass.borderSpecular,
                          width: 1.1,
                        ),
                      ),
                      child: Center(
                        child: TextField(
                          controller: _otpControllers[index],
                          focusNode: _otpFocusNodes[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(1),
                          ],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: glass.textPrimary,
                          ),
                          decoration: InputDecoration(
                            hintText: '—',
                            hintStyle: TextStyle(
                              fontSize: 16,
                              color: glass.textMuted,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty && index < _otpLength - 1) {
                              _otpFocusNodes[index + 1].requestFocus();
                            } else if (value.isEmpty && index > 0) {
                              _otpFocusNodes[index - 1].requestFocus();
                            }
                            setState(() {});
                          },
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: _fillSampleCode,
                child: Text(
                  'Tap here to fill the sample code.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: glass.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),

        const Spacer(),
        GlassButton(
          label: 'Verify Code',
          showArrow: true,
          onPressed: _verifyCode,
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton(
            onPressed: _fillSampleCode,
            child: Text(
              'Resend code',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: glass.textAccent,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
