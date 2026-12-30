import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';
import 'widgets/onboarding_cards.dart';

/// Screen 02 — Swipeable 3-page Get Started Onboarding.
///
/// Matches:
/// - `02 Get Started.png` (01/03)
/// - `02 Get Started · Tailored CV.png` (02/03)
/// - `02 Get Started · Email drafts.png` (03/03)
class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardingPageData(
      step: '01 / 03',
      title: 'Find jobs in\nmore places.',
      subtitle: 'Search job boards and company career pages in one place.',
      preview: SourcesPreviewCard(),
    ),
    _OnboardingPageData(
      step: '02 / 03',
      title: 'Tailor your CV\nto the role.',
      subtitle:
          'Built-in AI adapts your CV to each job. You review the changes before applying.',
      preview: TailoredCvPreviewCard(),
    ),
    _OnboardingPageData(
      step: '03 / 03',
      title: 'Review and send\nwith confidence.',
      subtitle:
          'Get a ready-to-send email draft for each role. Edit it before you send.',
      preview: EmailDraftPreviewCard(),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 340),
        curve: Curves.easeOutCubic,
      );
    } else {
      context.push(AppRoutes.login);
    }
  }

  void _onSkip() => context.go(AppRoutes.login);

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final isLast = _currentPage == _pages.length - 1;

    return GlassScaffold(
      appBar: GlassAppBar(
        title: 'Job Hunter',
        showBack: true,
        onBack: _currentPage > 0
            ? () => _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                )
            : () => context.go(AppRoutes.splash),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Swipeable page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final data = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 290,
                          width: double.infinity,
                          child: data.preview,
                        ),
                        const SizedBox(height: 26),
                        Text(
                          data.step,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.5,
                            color: glass.textAccent,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data.title,
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -0.7,
                            height: 1.12,
                            color: glass.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          data.subtitle,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.45,
                            color: glass.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Animated dot indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final active = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: active ? 22 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: active ? glass.dotActive : glass.dotInactive,
                    borderRadius: BorderRadius.circular(999),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: GlassButton(
                label: isLast ? 'Get Started' : 'Next',
                showArrow: true,
                onPressed: _onNext,
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _onSkip,
              child: Text(
                'Skip',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: glass.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.preview,
  });

  final String step;
  final String title;
  final String subtitle;
  final Widget preview;
}
