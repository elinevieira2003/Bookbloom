import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants.dart';
import 'core/router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/palette.dart';
import 'features/settings/settings_notifier.dart';
import 'l10n/generated/app_localizations.dart';

class BookbloomApp extends ConsumerWidget {
  const BookbloomApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);

    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        // Default seed = device color when available, else terracotta (§9.3).
        final seed =
            settings.seed.color ??
            lightDynamic?.primary ??
            BrandColors.terracotta;
        return MaterialApp.router(
          title: kAppName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(seed, settings.font),
          darkTheme: AppTheme.dark(seed, settings.font),
          themeMode: settings.themeMode,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          localeResolutionCallback: (device, supported) {
            for (final s in supported) {
              if (s.languageCode == device?.languageCode) return s;
            }
            return const Locale('en');
          },
          routerConfig: router,
        );
      },
    );
  }
}
