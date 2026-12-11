import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants.dart';
import 'core/l10n/fallback_localizations.dart';
import 'core/router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/messenger.dart';
import 'features/help/tour/tour_overlay.dart';
import 'features/settings/settings_notifier.dart';
import 'features/settings/settings_sync.dart';
import 'l10n/generated/app_localizations.dart';

class BookbloomApp extends ConsumerWidget {
  const BookbloomApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    ref.watch(settingsSyncProvider);
    final router = ref.watch(routerProvider);
    // Picks the Noto fallback font for scripts like Arabic or CJK.
    final language =
        (settings.locale ?? WidgetsBinding.instance.platformDispatcher.locale)
            .languageCode;

    return MaterialApp.router(
      title: kAppName,
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: rootMessengerKey,
      theme: AppTheme.light(settings.seed, settings.font, language),
      darkTheme: AppTheme.dark(settings.seed, settings.font, language),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      localeResolutionCallback: (device, supported) {
        for (final s in supported) {
          if (s.languageCode == device?.languageCode) return s;
        }
        return const Locale('en');
      },
      routerConfig: router,
      // Text size from Settings, on top of the device's own setting.
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final device = mq.textScaler.scale(14) / 14;
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(
              (device * settings.textScale).clamp(0.85, 2.0),
            ),
          ),
          child: TourHost(child: child!),
        );
      },
    );
  }
}
