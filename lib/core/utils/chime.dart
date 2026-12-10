import 'package:flutter/services.dart';

import 'chime/chime_stub.dart'
    if (dart.library.js_interop) 'chime/chime_web.dart'
    as impl;

/// A short, gentle "ding" plus a vibration (Settings → Focus → "Vibrate and
/// play a sound when the plant is fully grown").
///
/// On the web the sound is two soft notes made with the browser's Web Audio
/// (no sound files). On Android it is the system alert sound and a buzz.
Future<void> playFinishChime() async {
  HapticFeedback.heavyImpact();
  try {
    if (!impl.playChime()) await SystemSound.play(SystemSoundType.alert);
  } catch (_) {
    // Sound is a nice extra; never fail because of it.
  }
}
