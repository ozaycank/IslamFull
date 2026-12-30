import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/activity/presentation/screens/activity_screen.dart';
import '../../features/dua/presentation/screens/duas_screen.dart';
import '../../features/elifba/domain/elifba_models.dart';
import '../../features/elifba/presentation/screens/elifba_hub_screen.dart';
import '../../features/elifba/presentation/screens/elifba_lesson_screen.dart';
import '../../features/elifba/presentation/screens/elifba_practice_screen.dart';
import '../../features/elifba/presentation/screens/elifba_sources_screen.dart';
import '../../features/guidance/presentation/screens/ghusl_guide_screen.dart';
import '../../features/guidance/presentation/screens/islam_foundations_screen.dart';
import '../../features/guidance/presentation/screens/new_muslim_journey_screen.dart';
import '../../features/guidance/presentation/screens/prayer_guide_screen.dart';
import '../../features/hajj/presentation/screens/hajj_days_screen.dart';
import '../../features/hajj/presentation/screens/hajj_fundamentals_screen.dart';
import '../../features/hajj/presentation/screens/hajj_guide_screen.dart';
import '../../features/hajj/presentation/screens/hajj_special_cases_screen.dart';
import '../../features/hajj/presentation/screens/hajj_types_screen.dart';
import '../../features/hajj/presentation/screens/ihram_rules_screen.dart';
import '../../features/hajj/presentation/screens/umrah_guide_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/info/presentation/info_center_screen.dart';
import '../../features/info/presentation/wudu_guide_screen.dart';
import '../../features/menu/presentation/screens/about_screen.dart';
import '../../features/menu/presentation/screens/menu_screen.dart';
import '../../features/menu/presentation/screens/preferences_screen.dart';
import '../../features/menu/presentation/screens/privacy_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/prayer/qibla/presentation/qibla_screen.dart';
import '../../features/prayer/shared/presentation/screens/prayer_home_screen.dart';
import '../../features/quran/presentation/screens/quran_bookmarks_screen.dart';
import '../../features/quran/presentation/screens/quran_home_screen.dart';
import '../../features/quran/presentation/screens/quran_sources_screen.dart';
import '../../features/quran/presentation/screens/surah_detail_screen.dart';
import '../../features/qurban/presentation/screens/qurban_eid_guide_screen.dart';
import '../../features/qurban/presentation/screens/qurban_guide_screen.dart';
import '../../features/qurban/presentation/screens/qurban_hub_screen.dart';
import '../../features/ramadan/presentation/screens/ramadan_guide_screen.dart';
import '../../features/ramadan/presentation/screens/ramadan_hub_screen.dart';
import '../../features/religious_days/presentation/screens/religious_days_calendar_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/shell/presentation/screens/app_shell_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/tools/presentation/islamic_tools_screen.dart';
import '../../features/tools/presentation/tasbih_screen.dart';
import '../../features/zakat/presentation/screens/zakat_calculator_screen.dart';
import '../di/injection_container.dart';
import '../logging/logger_service.dart';
import 'app_navigation_observer.dart';
import 'app_routes.dart';
import 'route_fallback_screen.dart';
import 'route_location_policy.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter createRouter({
    String? initialLocation,
  }) {
    final safeInitialLocation =
        RouteLocationPolicy.sanitizeNotificationLocation(
              initialLocation,
            ) ??
            AppRoutes.splash;

    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: safeInitialLocation,
      observers: [
        AppNavigationObserver(
          getIt<LoggerService>(),
        ),
      ],
      errorBuilder: (
        context,
        state,
      ) {
        return const RouteFallbackScreen();
      },
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (
            context,
            state,
          ) =>
              const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (
            context,
            state,
          ) =>
              const OnboardingScreen(),
        ),

        // Full-screen routes.
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.settings,
          builder: (
            context,
            state,
          ) =>
              const SettingsScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.qibla,
          builder: (
            context,
            state,
          ) =>
              const QiblaScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.zakat,
          builder: (
            context,
            state,
          ) =>
              const ZakatCalculatorScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.hajj,
          builder: (
            context,
            state,
          ) =>
              const HajjGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.hajjFundamentals,
          builder: (
            context,
            state,
          ) =>
              const HajjFundamentalsScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.ihramRules,
          builder: (
            context,
            state,
          ) =>
              const IhramRulesScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.hajjTypes,
          builder: (
            context,
            state,
          ) =>
              const HajjTypesScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.hajjDays,
          builder: (
            context,
            state,
          ) =>
              const HajjDaysScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.umrahGuide,
          builder: (
            context,
            state,
          ) =>
              const UmrahGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.hajjSpecialCases,
          builder: (
            context,
            state,
          ) =>
              const HajjSpecialCasesScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.about,
          builder: (
            context,
            state,
          ) =>
              const AboutScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.privacy,
          builder: (
            context,
            state,
          ) =>
              const PrivacyScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.preferences,
          builder: (
            context,
            state,
          ) =>
              const PreferencesScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.tools,
          builder: (
            context,
            state,
          ) =>
              const IslamicToolsScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.tasbih,
          builder: (
            context,
            state,
          ) =>
              const TasbihScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.infoCenter,
          builder: (
            context,
            state,
          ) =>
              const InfoCenterScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.religiousDays,
          builder: (context, state) => const ReligiousDaysCalendarScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.elifba,
          builder: (context, state) => const ElifbaHubScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.elifbaSources,
          builder: (context, state) => const ElifbaSourcesScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.elifbaLesson,
          redirect: (context, state) {
            final moduleId = ElifbaModuleId.tryParse(
              state.pathParameters['moduleId'],
            );
            if (moduleId == null) {
              return AppRoutes.elifba;
            }
            return null;
          },
          builder: (context, state) {
            final moduleId = ElifbaModuleId.tryParse(
              state.pathParameters['moduleId'],
            )!;
            return ElifbaLessonScreen(
              moduleId: moduleId,
              initialLessonId: state.uri.queryParameters['lesson'],
            );
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.elifbaPractice,
          redirect: (context, state) {
            final moduleId = ElifbaModuleId.tryParse(
              state.pathParameters['moduleId'],
            );
            if (moduleId == null) {
              return AppRoutes.elifba;
            }
            return null;
          },
          builder: (context, state) {
            final moduleId = ElifbaModuleId.tryParse(
              state.pathParameters['moduleId'],
            )!;
            return ElifbaPracticeScreen(moduleId: moduleId);
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.newMuslimJourney,
          builder: (
            context,
            state,
          ) =>
              const NewMuslimJourneyScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.islamFoundations,
          builder: (
            context,
            state,
          ) =>
              const IslamFoundationsScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.wuduGuide,
          builder: (
            context,
            state,
          ) =>
              const WuduGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.prayerGuide,
          builder: (
            context,
            state,
          ) =>
              const PrayerGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.ghuslGuide,
          builder: (
            context,
            state,
          ) =>
              const GhuslGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.duas,
          builder: (
            context,
            state,
          ) =>
              const DuasScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.ramadan,
          builder: (
            context,
            state,
          ) =>
              const RamadanHubScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.ramadanGuide,
          builder: (
            context,
            state,
          ) =>
              const RamadanGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.qurban,
          builder: (
            context,
            state,
          ) =>
              const QurbanHubScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.qurbanGuide,
          builder: (
            context,
            state,
          ) =>
              const QurbanGuideScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: AppRoutes.qurbanEidGuide,
          builder: (
            context,
            state,
          ) =>
              const QurbanEidGuideScreen(),
        ),

        StatefulShellRoute.indexedStack(
          builder: (
            context,
            state,
            navigationShell,
          ) {
            return AppShellScreen(
              navigationShell: navigationShell,
            );
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (
                    context,
                    state,
                  ) =>
                      const HomeScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.prayer,
                  builder: (
                    context,
                    state,
                  ) =>
                      const PrayerHomeScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.quran,
                  builder: (
                    context,
                    state,
                  ) =>
                      const QuranHomeScreen(),
                  routes: [
                    GoRoute(
                      path: AppRoutes.quranBookmarksSegment,
                      builder: (
                        context,
                        state,
                      ) =>
                          const QuranBookmarksScreen(),
                    ),
                    GoRoute(
                      path: AppRoutes.quranSourcesSegment,
                      builder: (
                        context,
                        state,
                      ) =>
                          const QuranSourcesScreen(),
                    ),
                    GoRoute(
                      path: AppRoutes.surahDetailSegment,
                      redirect: (
                        context,
                        state,
                      ) {
                        final surahNumber =
                            RouteLocationPolicy.tryParseSurahNumber(
                          state.pathParameters['id'],
                        );

                        if (surahNumber == null) {
                          return AppRoutes.quran;
                        }

                        return null;
                      },
                      builder: (
                        context,
                        state,
                      ) {
                        final surahNumber =
                            RouteLocationPolicy.tryParseSurahNumber(
                          state.pathParameters['id'],
                        )!;

                        final ayah = RouteLocationPolicy.tryParseAyahNumber(
                          state.uri.queryParameters['ayah'],
                        );

                        return SurahDetailScreen(
                          surahNumber: surahNumber,
                          jumpToAyah: ayah,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.activity,
                  builder: (
                    context,
                    state,
                  ) =>
                      const ActivityScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.menu,
                  builder: (
                    context,
                    state,
                  ) =>
                      const MenuScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
