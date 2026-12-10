import 'dart:js_interop';

@JS('AudioContext')
extension type _AudioContext._(JSObject _) implements JSObject {
  external _AudioContext();
  external double get currentTime;
  external JSObject get destination;
  external _Oscillator createOscillator();
  external _Gain createGain();
}

extension type _Param._(JSObject _) implements JSObject {
  external void setValueAtTime(double value, double time);
  external void exponentialRampToValueAtTime(double value, double time);
}

extension type _Oscillator._(JSObject _) implements JSObject {
  external set type(String value);
  external _Param get frequency;
  external void connect(JSObject node);
  external void start(double when);
  external void stop(double when);
}

extension type _Gain._(JSObject _) implements JSObject {
  external _Param get gain;
  external void connect(JSObject node);
}

/// Two soft sine notes (E5 then A5), about a second long.
bool playChime() {
  final ctx = _AudioContext();
  final now = ctx.currentTime;
  void note(double freq, double start) {
    final osc = ctx.createOscillator()..type = 'sine';
    final gain = ctx.createGain();
    osc.frequency.setValueAtTime(freq, now + start);
    gain.gain.setValueAtTime(0.0001, now + start);
    gain.gain.exponentialRampToValueAtTime(0.2, now + start + 0.03);
    gain.gain.exponentialRampToValueAtTime(0.0001, now + start + 0.8);
    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(now + start);
    osc.stop(now + start + 0.85);
  }

  note(659.25, 0);
  note(880, 0.18);
  return true;
}
