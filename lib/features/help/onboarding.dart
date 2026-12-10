import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../settings/settings_notifier.dart';

/// Whether the welcome tour was seen (or skipped) on this device.
class OnboardingNotifier extends Notifier<bool> {
  static const key = 'onboarding.done';

  @override
  bool build() => ref.read(sharedPreferencesProvider).getBool(key) ?? false;

  void markDone() {
    state = true;
    ref.read(sharedPreferencesProvider).setBool(key, true);
  }
}

final onboardingDoneProvider = NotifierProvider<OnboardingNotifier, bool>(
  OnboardingNotifier.new,
);
