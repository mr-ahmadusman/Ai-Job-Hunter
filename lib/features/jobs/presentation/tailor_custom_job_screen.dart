import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/state/phase2_providers.dart';
import '../../../core/theme/app_theme_colors.dart';
import '../../../core/widgets/widgets.dart';

/// Screen 14 — Tailor a Custom Job (Manual Entry).
///
/// Matches `14 Tailor Custom Job.png`, `Light`, and `Blue Glass`.
class TailorCustomJobScreen extends ConsumerStatefulWidget {
  const TailorCustomJobScreen({super.key});

  @override
  ConsumerState<TailorCustomJobScreen> createState() =>
      _TailorCustomJobScreenState();
}

class _TailorCustomJobScreenState extends ConsumerState<TailorCustomJobScreen> {
  static const _maxChars = 5000;

  final _companyController = TextEditingController(text: 'Northstar Labs');
  final _titleController =
      TextEditingController(text: 'Senior Full-Stack .NET Engineer');
  final _urlController =
      TextEditingController(text: 'https://northstarlabs.example/careers/net');
  final _descriptionController = TextEditingController(
    text:
        'Build features for a multi-tenant SaaS platform. Own .NET 8 APIs and React workflows, improve performance, and ship with a distributed engineering team. Collaborate across product and design. Experience with SQL and Azure is preferred.',
  );

  @override
  void dispose() {
    _companyController.dispose();
    _titleController.dispose();
    _urlController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    final created = ref.read(jobsProvider.notifier).addCustomJob(
          company: _companyController.text,
          title: _titleController.text,
          url: _urlController.text,
          description: _descriptionController.text,
        );
    ref.read(selectedJobIdProvider.notifier).state = created.id;
    context.push('${AppRoutes.cvCoverPreview}?tab=0');
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final charCount = _descriptionController.text.length;

    return GlassScaffold(
      appBar: const GlassAppBar(
        title: 'Job Hunter',
        showWorkspaceChrome: true,
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: GlassBottomNav(
        currentIndex: 2,
        onTap: (index) {
          ref.read(activeTabProvider.notifier).state = index;
          context.go(AppRoutes.home);
        },
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Icon(
                        Icons.chevron_left_rounded,
                        size: 22,
                        color: glass.textAccent,
                      ),
                    ),
                  ),
                  Text(
                    'MANUAL ENTRY',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                      color: glass.textAccent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Tailor a custom job',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.6,
                  color: glass.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Bring a job from any source.',
                style: TextStyle(
                  fontSize: 14.5,
                  color: glass.textSecondary,
                ),
              ),
              const SizedBox(height: 18),

              GlassTextField(
                label: 'Company',
                hint: 'Northstar Labs',
                controller: _companyController,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 14),

              GlassTextField(
                label: 'Title',
                hint: 'Senior Full-Stack .NET Engineer',
                controller: _titleController,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 14),

              GlassTextField(
                label: 'URL',
                hint: 'https://company.example/careers/role',
                controller: _urlController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                prefixIcon: Icon(
                  Icons.link_rounded,
                  size: 19,
                  color: glass.iconMuted,
                ),
              ),
              const SizedBox(height: 14),

              Padding(
                padding: const EdgeInsets.only(left: 2, bottom: 7),
                child: Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: glass.textSecondary,
                  ),
                ),
              ),
              GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  children: [
                    TextField(
                      controller: _descriptionController,
                      maxLines: 8,
                      maxLength: _maxChars,
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.45,
                        color: glass.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Paste the full job description here...',
                        hintStyle: TextStyle(color: glass.textMuted),
                        border: InputBorder.none,
                        counterText: '',
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Job description',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: glass.textMuted,
                          ),
                        ),
                        Text(
                          '$charCount / 5,000',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: glass.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              GlassButton(
                label: 'Make CV + cover letter',
                leading: const Icon(
                  Icons.auto_awesome_outlined,
                  size: 18,
                  color: Colors.white,
                ),
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
