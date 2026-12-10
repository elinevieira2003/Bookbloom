import 'package:intl/intl.dart';

import '../../l10n/generated/app_localizations.dart';

/// "just now", "5 min ago", "3 h ago", "yesterday", "4 days ago", or a date.
String relativeTime(
  AppLocalizations l10n,
  DateTime time,
  DateTime now,
  String locale,
) {
  final diff = now.difference(time);
  if (diff.inMinutes < 1) return l10n.timeJustNow;
  if (diff.inMinutes < 60) return l10n.timeMinutesAgo(diff.inMinutes);
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  final days = today.difference(day).inDays;
  if (days == 0) return l10n.timeHoursAgo(diff.inHours);
  if (days == 1) return l10n.timeYesterday;
  if (days < 7) return l10n.timeDaysAgo(days);
  return DateFormat.yMMMd(locale).format(time);
}
