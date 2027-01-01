import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/forgot_otp_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/home/presentation/home_shell_screen.dart';
import '../../features/jobs/presentation/application_tracker_screen.dart';
import '../../features/jobs/presentation/cv_cover_preview_screen.dart';
import '../../features/jobs/presentation/job_detail_screen.dart';
import '../../features/jobs/presentation/sources_coverage_screen.dart';
import '../../features/jobs/presentation/tailor_custom_job_screen.dart';
import '../../features/onboarding/presentation/get_started_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/profile/presentation/cv_profile_preview_screen.dart';
import '../../features/profile/presentation/profile_setup_screen.dart';
import '../../features/profile/presentation/quick_start_guide_screen.dart';
import '../../features/settings/presentation/ai_engine_selector_screen.dart';
import '../../features/settings/presentation/help_report_about_screen.dart';
import '../../features/settings/presentation/settings_limits_screen.dart';
import 'app_routes.dart';

/// App-wide GoRouter instance with smooth fade-slide transitions.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => _fadePage(state, const SplashScreen()),
      ),
      GoRoute(
        path: AppRoutes.getStarted,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const GetStartedScreen()),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const RegisterScreen()),
      ),
      GoRoute(
        path: AppRoutes.forgotOtp,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const ForgotOtpScreen()),
      ),
      GoRoute(
        path: AppRoutes.profileSetup,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const ProfileSetupScreen()),
      ),
      GoRoute(
        path: AppRoutes.quickStart,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const QuickStartGuideScreen()),
      ),
      GoRoute(
        path: AppRoutes.cvPreview,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const CvProfilePreviewScreen()),
      ),
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) =>
            _fadePage(state, const HomeShellScreen()),
      ),
      GoRoute(
        path: AppRoutes.aiEngine,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const AiEngineSelectorScreen()),
      ),
      GoRoute(
        path: AppRoutes.jobDetail,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const JobDetailScreen()),
      ),
      GoRoute(
        path: AppRoutes.tailorCustomJob,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const TailorCustomJobScreen()),
      ),
      GoRoute(
        path: AppRoutes.cvCoverPreview,
        pageBuilder: (context, state) {
          final tabParam = state.uri.queryParameters['tab'];
          final initialTab = int.tryParse(tabParam ?? '0') ?? 0;
          return _slideFadePage(
            state,
            CvCoverPreviewScreen(initialTab: initialTab),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.sourcesCoverage,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const SourcesCoverageScreen()),
      ),
      GoRoute(
        path: AppRoutes.applicationTracker,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const ApplicationTrackerScreen()),
      ),
      GoRoute(
        path: AppRoutes.settingsLimits,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const SettingsLimitsScreen()),
      ),
      GoRoute(
        path: AppRoutes.helpReportAbout,
        pageBuilder: (context, state) =>
            _slideFadePage(state, const HelpReportAboutScreen()),
      ),
    ],
  );
});

CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 360),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}

CustomTransitionPage<void> _slideFadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
