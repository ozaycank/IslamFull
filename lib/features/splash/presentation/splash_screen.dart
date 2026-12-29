import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:islamfull/core/extensions/context_extensions.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/features/onboarding/application/onboarding_coordinator.dart';
import 'package:islamfull/shared/design_system/tokens/app_spacing.dart';
import 'package:islamfull/shared/widgets/app_logo.dart';
import 'package:islamfull/shared/widgets/loading_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;
  String? _appVersion;
  String _postSplashRoute = AppRoutes.home;
  Future<String>? _routeResolution;
  bool _routeResolved = false;

  @override
  void initState() {
    super.initState();

    unawaited(_loadAppVersion());
    _routeResolution = OnboardingCoordinator.resolvePostSplashRoute().then(
      (route) {
        _postSplashRoute = route;
        _routeResolved = true;
        return route;
      },
    );

    _navigationTimer = Timer(
      const Duration(
        milliseconds: 1200,
      ),
      () {
        unawaited(_navigateAfterSplash());
      },
    );
  }

  Future<void> _navigateAfterSplash() async {
    final targetRoute = _routeResolved
        ? _postSplashRoute
        : await (_routeResolution ?? Future<String>.value(AppRoutes.home));
    if (!mounted) {
      return;
    }
    context.go(targetRoute);
  }

  Future<void> _loadAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();

      if (!mounted) {
        return;
      }

      setState(() {
        _appVersion = packageInfo.version;
      });
    } catch (_) {
      // Keep the splash screen usable if version metadata is unavailable.
    }
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/islamfull_splash_background.png',
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          ),
          if (isDark)
            ColoredBox(
              key: const Key('splash_dark_scrim'),
              color: colorScheme.surface.withValues(alpha: 0.88),
            ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xl,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - (AppSpacing.xl * 2),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppLogo(
                          size: 104,
                        ),
                        const SizedBox(
                          height: AppSpacing.lg,
                        ),
                        Text(
                          context.l10n.appTitle,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        if (_appVersion != null)
                          Text(
                            context.l10n.appVersionLabel(_appVersion!),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        const SizedBox(
                          height: AppSpacing.xxl,
                        ),
                        const LoadingIndicator(),
                        const SizedBox(
                          height: AppSpacing.md,
                        ),
                        Text(
                          context.l10n.splashLoading,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
