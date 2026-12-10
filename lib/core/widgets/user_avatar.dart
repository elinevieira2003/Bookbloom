import 'package:material_ui/material_ui.dart';

import '../../features/auth/app_user.dart';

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
