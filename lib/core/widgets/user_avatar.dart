import 'package:material_ui/material_ui.dart';

import '../../features/auth/app_user.dart';
import '../theme/palette.dart';
import '../utils/hashing.dart';

/// Round avatar: Google photo, else initials, else a person icon (guests).
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.user, this.radius = 16});

  final AppUser? user;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final u = user;
    final photo = u?.photoUrl;
    final showInitials = u != null && !u.isGuest && u.friendlyName != null;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primaryContainer,
      foregroundImage: photo != null ? NetworkImage(photo) : null,
      onForegroundImageError: photo != null ? (_, _) {} : null,
      child: showInitials
          ? Text(
              u.initials,
              style: TextStyle(
                fontSize: radius * 0.8,
                fontWeight: FontWeight.w700,
                color: scheme.onPrimaryContainer,
              ),
            )
          : Icon(
              Icons.person_rounded,
              size: radius * 1.2,
              color: scheme.onPrimaryContainer,
            ),
    );
  }
}

/// Avatar for any profile: photo, else initials on a brand color picked
/// from the name (spec §8.5).
class NameAvatar extends StatelessWidget {
  const NameAvatar({
    super.key,
    required this.name,
    this.photoUrl,
    this.radius = 20,
  });

  final String name;
  final String? photoUrl;
  final double radius;

  static String initialsOf(String name) {
    final parts = name
        .replaceFirst('@', '')
        .split(RegExp(r'[\s._-]+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final color = BrandColors
        .spinePalette[stableHash(name) % BrandColors.spinePalette.length];
    final onColor =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? BrandColors.paper
        : BrandColors.espresso;
    final photo = photoUrl;
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: radius,
        backgroundColor: color,
        foregroundImage: photo != null ? NetworkImage(photo) : null,
        onForegroundImageError: photo != null ? (_, _) {} : null,
        child: Text(
          initialsOf(name),
          style: TextStyle(
            fontSize: radius * 0.8,
            fontWeight: FontWeight.w700,
            color: onColor,
          ),
        ),
      ),
    );
  }
}
