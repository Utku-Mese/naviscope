import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../features/onboarding/onboarding_screen.dart';
import '../state/locale_notifier.dart';
import '../state/onboarding_notifier.dart';
import 'android_gnss_resume_listener.dart';
import 'keep_screen_on.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class NaviscopeApp extends ConsumerWidget {
  const NaviscopeApp({super.key});

  static const _delegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final onboarding = ref.watch(onboardingProvider);

    // If the flag cannot be read, go straight to the app.
    final isOnboardingDone = onboarding.hasError ? true : onboarding.valueOrNull;

    if (isOnboardingDone != true) {
      return MaterialApp(
        onGenerateTitle: _title,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        locale: locale,
        localizationsDelegates: _delegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: isOnboardingDone == null
            ? const Scaffold(body: Center(child: CircularProgressIndicator()))
            : const OnboardingScreen(),
      );
    }

    return MaterialApp.router(
      onGenerateTitle: _title,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      locale: locale,
      localizationsDelegates: _delegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
      builder: (context, child) => KeepScreenOn(
        child: AndroidGnssResumeListener(child: child!),
      ),
    );
  }

  static String _title(BuildContext context) =>
      AppLocalizations.of(context)!.appTitle;
}
