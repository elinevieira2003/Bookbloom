/// Stable 32-bit FNV-1a hash of [text].
///
/// Unlike `String.hashCode`, this gives the same number on every platform
/// and every run, so generated artwork (book spines) never changes.
int stableHash(String text) {
  var hash = 0x811c9dc5;
  for (final unit in text.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash;
}
