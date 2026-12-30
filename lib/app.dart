import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/state/theme_provider.dart';
import 'core/theme/app_theme.dart';

/// Root widget for Job Hunter v2.1.0.
class JobHunterApp extends ConsumerWidget {
  const JobHunterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(appRouterProvider);

    final overlayStyle = themeMode.isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
      child: MaterialApp.router(
        title: 'Job Hunter',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(themeMode),
        routerConfig: router,
      ),
    );
  }
}
