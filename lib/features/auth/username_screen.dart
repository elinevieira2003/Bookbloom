import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_logo.dart';
import '../../core/widgets/messenger.dart';
import '../../core/widgets/help_button.dart';
import '../../l10n/generated/app_localizations.dart';
import 'auth_providers.dart';
import 'user_profile_repository.dart';

enum _Check { idle, checking, available, taken, invalid, failed }

/// "Choose your @username": shown once, after the first sign-in of a
/// non-guest account (spec §8.1). Suggests a name from the email and
/// checks availability while typing.
class UsernameScreen extends ConsumerStatefulWidget {
  const UsernameScreen({super.key});

  @override
  ConsumerState<UsernameScreen> createState() => _UsernameScreenState();
}

class _UsernameScreenState extends ConsumerState<UsernameScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  _Check _check = _Check.idle;
  bool _saving = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authStateProvider).value;
    _controller.text = suggestUsername(user?.email ?? user?.displayName);
    _scheduleCheck(immediate: true);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _scheduleCheck({bool immediate = false}) {
    _debounce?.cancel();
    final name = _controller.text;
    if (!kUsernamePattern.hasMatch(name)) {
      setState(() => _check = _Check.invalid);
      return;
    }
    setState(() => _check = _Check.checking);
    _debounce = Timer(
      immediate ? Duration.zero : const Duration(milliseconds: 400),
      () => _checkNow(name),
    );
  }

  Future<void> _checkNow(String name) async {
    final id = ++_requestId;
    _Check result;
    try {
      final free = await ref
          .read(userProfileRepositoryProvider)
          .isUsernameAvailable(name);
      result = free ? _Check.available : _Check.taken;
    } catch (_) {
      result = _Check.failed;
    }
    // Ignore answers for text the person has already changed.
    if (mounted && id == _requestId) setState(() => _check = result);
  }

  Future<void> _save() async {
    final user = ref.read(authStateProvider).value;
    if (user == null || _check != _Check.available || _saving) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(userProfileRepositoryProvider)
          .claimUsername(user, _controller.text);
      if (!mounted) return;
      showAppSnackBar(AppLocalizations.of(context).welcomeSignedIn);
      // Router redirect moves on to the shelves once this is false.
      ref.invalidate(needsUsernameProvider);
    } on UsernameTakenException {
      if (mounted) setState(() => _check = _Check.taken);
    } catch (_) {
      if (mounted) setState(() => _check = _Check.failed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final (IconData? icon, Color? color, String? message) = switch (_check) {
      _Check.idle || _Check.checking => (null, null, null),
      _Check.available => (
        Icons.check_circle_rounded,
        theme.brightness == Brightness.dark
            ? Colors.green.shade300
            : Colors.green.shade800,
        l10n.usernameAvailable,
      ),
      _Check.taken => (Icons.cancel_rounded, scheme.error, l10n.usernameTaken),
      _Check.invalid => (
        Icons.info_outline_rounded,
        scheme.error,
        l10n.usernameInvalid,
      ),
      _Check.failed => (
        Icons.wifi_off_rounded,
        scheme.error,
        l10n.usernameCheckFailed,
      ),
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          const HelpButton(section: 'account'),
          TextButton(
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
            child: Text(l10n.accountLogOut),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: AppLogo(size: 88)),
                  const SizedBox(height: 12),
                  Text(
                    l10n.usernameTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.usernameBody,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _controller,
                    autofocus: true,
                    enabled: !_saving,
                    maxLength: 20,
                    autocorrect: false,
                    inputFormatters: [
                      _LowercaseFormatter(),
                      FilteringTextInputFormatter.allow(RegExp('[a-z0-9_]')),
                    ],
                    onChanged: (_) => _scheduleCheck(),
                    onSubmitted: (_) => _save(),
                    decoration: InputDecoration(
                      labelText: l10n.usernameLabel,
                      prefixText: '@',
                      border: const OutlineInputBorder(),
                      suffixIcon: _check == _Check.checking
                          ? const Padding(
                              padding: EdgeInsets.all(14),
                              child: SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : (icon == null ? null : Icon(icon, color: color)),
                    ),
                  ),
                  SizedBox(
                    height: 28,
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        _check == _Check.checking
                            ? l10n.usernameChecking
                            : message ?? '',
                        style: TextStyle(color: color),
                      ),
                    ),
                  ),
                  if (_check == _Check.failed)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        onPressed: () => _scheduleCheck(immediate: true),
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(l10n.retry),
                      ),
                    ),
                  const SizedBox(height: 8),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    onPressed: _check == _Check.available && !_saving
                        ? _save
                        : null,
                    child: _saving
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(l10n.usernameContinue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LowercaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toLowerCase());
}
