import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/help_button.dart';
import '../../core/widgets/language_picker.dart';
import '../../core/widgets/messenger.dart';
import '../../l10n/generated/app_localizations.dart';
import 'auth_providers.dart';
import 'auth_repository.dart';

enum LoginMode { signIn, create }

enum _Busy { none, email, google, guest }

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// One screen to sign in AND create an account (spec §3.1, §8.1).
/// Guests also come here to upgrade; then their data is linked, not lost.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.initialMode = LoginMode.signIn});

  final LoginMode initialMode;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  late LoginMode _mode = widget.initialMode;
  bool _obscure = true;
  _Busy _busy = _Busy.none;
  AuthFailure? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _isBusy => _busy != _Busy.none;

  void _setMode(LoginMode mode) => setState(() {
    _mode = mode;
    _error = null;
    _formKey.currentState?.reset();
  });

  Future<void> _run(
    _Busy which,
    Future<SignInResult?> Function() action,
  ) async {
    if (_isBusy) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = which;
      _error = null;
    });
    try {
      final result = await action();
      switch (result) {
        case SignInResult.guestLinked:
          showAppSnackBar(l10n.guestLinkedMessage);
        case SignInResult.guestNotMerged:
          showAppSnackBar(l10n.guestNotMergedMessage);
        case SignInResult.ok || null:
          break;
      }
      // Signed-in people are moved on by the router redirect. Guests may
      // stay on /login (to upgrade later), so send them in explicitly.
      if (mounted && which == _Busy.guest) context.go('/shelves');
    } on AuthException catch (e) {
      if (mounted && e.failure != AuthFailure.cancelled) {
        setState(() => _error = e.failure);
      }
    } finally {
      if (mounted) setState(() => _busy = _Busy.none);
    }
  }

  void _submitEmail() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final repo = ref.read(authRepositoryProvider);
    final email = _email.text.trim();
    final password = _password.text;
    TextInput.finishAutofillContext();
    _run(
      _Busy.email,
      () => _mode == LoginMode.signIn
          ? repo.signInWithEmail(email, password)
          : repo.createAccount(email, password),
    );
  }

  void _google() =>
      _run(_Busy.google, ref.read(authRepositoryProvider).signInWithGoogle);

  void _guest() => _run(_Busy.guest, () async {
    await ref.read(authRepositoryProvider).continueAsGuest();
    return null;
  });

  Future<void> _forgotPassword() async {
    final sentTo = await showDialog<String>(
      context: context,
      builder: (_) => _ResetPasswordDialog(initialEmail: _email.text.trim()),
    );
    if (sentTo != null && mounted) {
      showAppSnackBar(AppLocalizations.of(context).resetSent(sentTo));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final user = ref.watch(authStateProvider).value;
    final isGuest = user?.isGuest ?? false;
    final demo = ref.watch(demoModeProvider);
    final creating = _mode == LoginMode.create;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: isGuest
            ? IconButton(
                tooltip: l10n.loginBackToApp,
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => context.go('/shelves'),
              )
            : null,
        actions: const [
          LanguageButton(),
          HelpButton(section: 'account'),
          SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.surfaceContainerLow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                      child: AutofillGroup(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Center(child: AppLogo(size: 96)),
                              const SizedBox(height: 8),
                              Text(
                                kAppName,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isGuest
                                    ? l10n.loginUpgradeHint
                                    : l10n.appTagline,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              if (demo) ...[
                                const SizedBox(height: 12),
                                _Notice(
                                  icon: Icons.science_outlined,
                                  text: l10n.loginDemoMode,
                                ),
                                if (kDebugMode &&
                                    ref.watch(demoReasonProvider) != null) ...[
                                  const SizedBox(height: 4),
                                  SelectableText(
                                    ref.watch(demoReasonProvider)!,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ],
                              const SizedBox(height: 20),
                              SegmentedButton<LoginMode>(
                                showSelectedIcon: false,
                                segments: [
                                  ButtonSegment(
                                    value: LoginMode.signIn,
                                    label: Text(l10n.loginModeSignIn),
                                  ),
                                  ButtonSegment(
                                    value: LoginMode.create,
                                    label: Text(l10n.loginModeCreate),
                                  ),
                                ],
                                selected: {_mode},
                                onSelectionChanged: _isBusy
                                    ? null
                                    : (s) => _setMode(s.first),
                              ),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: _email,
                                enabled: !_isBusy,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const [AutofillHints.email],
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  labelText: l10n.loginEmail,
                                  prefixIcon: const Icon(
                                    Icons.mail_outline_rounded,
                                  ),
                                  border: const OutlineInputBorder(),
                                ),
                                validator: (v) =>
                                    _emailPattern.hasMatch(v?.trim() ?? '')
                                    ? null
                                    : l10n.validationEmail,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _password,
                                enabled: !_isBusy,
                                obscureText: _obscure,
                                autofillHints: [
                                  creating
                                      ? AutofillHints.newPassword
                                      : AutofillHints.password,
                                ],
                                textInputAction: creating
                                    ? TextInputAction.next
                                    : TextInputAction.done,
                                onFieldSubmitted: creating
                                    ? null
                                    : (_) => _submitEmail(),
                                decoration: InputDecoration(
                                  labelText: l10n.loginPassword,
                                  prefixIcon: const Icon(
                                    Icons.lock_outline_rounded,
                                  ),
                                  border: const OutlineInputBorder(),
                                  suffixIcon: IconButton(
                                    tooltip: _obscure
                                        ? l10n.loginShowPassword
                                        : l10n.loginHidePassword,
                                    icon: Icon(
                                      _obscure
                                          ? Icons.visibility_rounded
                                          : Icons.visibility_off_rounded,
                                    ),
                                    onPressed: () =>
                                        setState(() => _obscure = !_obscure),
                                  ),
                                ),
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return l10n.validationPasswordEmpty;
                                  }
                                  if (creating && v.length < 6) {
                                    return l10n.validationPasswordShort;
                                  }
                                  return null;
                                },
                              ),
                              AnimatedSize(
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeOut,
                                alignment: AlignmentDirectional.topCenter,
                                child: creating
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 12),
                                        child: TextFormField(
                                          controller: _confirm,
                                          enabled: !_isBusy,
                                          obscureText: _obscure,
                                          autofillHints: const [
                                            AutofillHints.newPassword,
                                          ],
                                          textInputAction: TextInputAction.done,
                                          onFieldSubmitted: (_) =>
                                              _submitEmail(),
                                          decoration: InputDecoration(
                                            labelText:
                                                l10n.loginConfirmPassword,
                                            prefixIcon: const Icon(
                                              Icons.lock_outline_rounded,
                                            ),
                                            border: const OutlineInputBorder(),
                                          ),
                                          validator: (v) => v == _password.text
                                              ? null
                                              : l10n.validationPasswordMismatch,
                                        ),
                                      )
                                    : Align(
                                        alignment:
                                            AlignmentDirectional.centerEnd,
                                        child: TextButton(
                                          onPressed: _isBusy
                                              ? null
                                              : _forgotPassword,
                                          child: Text(l10n.loginForgotPassword),
                                        ),
                                      ),
                              ),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: _error == null
                                    ? const SizedBox(height: 12)
                                    : Padding(
                                        key: ValueKey(_error),
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        child: _ErrorBox(
                                          message: authErrorMessage(
                                            l10n,
                                            _error!,
                                          ),
                                          action:
                                              _error ==
                                                      AuthFailure.emailInUse &&
                                                  creating
                                              ? TextButton(
                                                  onPressed: () => _setMode(
                                                    LoginMode.signIn,
                                                  ),
                                                  child: Text(
                                                    l10n.loginSignInInstead,
                                                  ),
                                                )
                                              : null,
                                        ),
                                      ),
                              ),
                              _BusyButton(
                                busy: _busy == _Busy.email,
                                enabled: !_isBusy,
                                filled: true,
                                onPressed: _submitEmail,
                                label: creating
                                    ? l10n.loginModeCreate
                                    : l10n.loginModeSignIn,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(child: Divider()),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: Text(l10n.loginOr),
                                    ),
                                    const Expanded(child: Divider()),
                                  ],
                                ),
                              ),
                              _BusyButton(
                                busy: _busy == _Busy.google,
                                enabled: !_isBusy,
                                filled: false,
                                icon: const _GoogleMark(),
                                onPressed: _google,
                                label: l10n.loginGoogle,
                              ),
                              if (!isGuest) ...[
                                const SizedBox(height: 8),
                                Center(
                                  child: _busy == _Busy.guest
                                      ? const Padding(
                                          padding: EdgeInsets.all(12),
                                          child: SizedBox.square(
                                            dimension: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                            ),
                                          ),
                                        )
                                      : TextButton(
                                          style: TextButton.styleFrom(
                                            minimumSize: const Size(48, 48),
                                          ),
                                          onPressed: _isBusy ? null : _guest,
                                          child: Text(l10n.loginGuest),
                                        ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.loginMadeBy(kGroupMembers.join(', ')),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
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

/// Friendly, translated sentence for each failure. Never raw error text.
String authErrorMessage(AppLocalizations l10n, AuthFailure f) => switch (f) {
  AuthFailure.invalidEmail => l10n.errInvalidEmail,
  AuthFailure.wrongCredentials => l10n.errWrongCredentials,
  AuthFailure.emailInUse => l10n.errEmailInUse,
  AuthFailure.weakPassword => l10n.errWeakPassword,
  AuthFailure.network => l10n.errNetwork,
  AuthFailure.tooManyRequests => l10n.errTooManyRequests,
  AuthFailure.userDisabled => l10n.errUserDisabled,
  AuthFailure.popupBlocked => l10n.errPopupBlocked,
  AuthFailure.providerDisabled => l10n.errProviderDisabled,
  AuthFailure.cancelled || AuthFailure.unknown => l10n.errUnknown,
};

class _BusyButton extends StatelessWidget {
  const _BusyButton({
    required this.busy,
    required this.enabled,
    required this.filled,
    required this.onPressed,
    required this.label,
    this.icon,
  });

  final bool busy;
  final bool enabled;
  final bool filled;
  final VoidCallback onPressed;
  final String label;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final child = busy
        ? const SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[icon!, const SizedBox(width: 10)],
              Flexible(child: Text(label, textAlign: TextAlign.center)),
            ],
          );
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
    final onTap = enabled ? onPressed : null;
    return Semantics(
      label: busy ? label : null,
      child: filled
          ? FilledButton(style: style, onPressed: onTap, child: child)
          : OutlinedButton(style: style, onPressed: onTap, child: child),
    );
  }
}

/// Simple "G" mark for the Google button (no image assets needed).
class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 24,
        height: 24,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Text(
          'G',
          style: TextStyle(
            color: Color(0xFF4285F4),
            fontWeight: FontWeight.w800,
            fontSize: 16,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message, this.action});

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 8, 10),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: scheme.onErrorContainer),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: scheme.onErrorContainer),
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: scheme.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: scheme.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResetPasswordDialog extends ConsumerStatefulWidget {
  const _ResetPasswordDialog({required this.initialEmail});

  final String initialEmail;

  @override
  ConsumerState<_ResetPasswordDialog> createState() =>
      _ResetPasswordDialogState();
}

class _ResetPasswordDialogState extends ConsumerState<_ResetPasswordDialog> {
  late final _email = TextEditingController(text: widget.initialEmail);
  final _formKey = GlobalKey<FormState>();
  bool _busy = false;
  AuthFailure? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_busy || !(_formKey.currentState?.validate() ?? false)) return;
    final email = _email.text.trim();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(email);
      if (mounted) Navigator.of(context).pop(email);
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.failure);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.resetTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.resetBody),
            const SizedBox(height: 16),
            TextFormField(
              controller: _email,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              onFieldSubmitted: (_) => _send(),
              decoration: InputDecoration(
                labelText: l10n.loginEmail,
                border: const OutlineInputBorder(),
              ),
              validator: (v) => _emailPattern.hasMatch(v?.trim() ?? '')
                  ? null
                  : l10n.validationEmail,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              _ErrorBox(message: authErrorMessage(l10n, _error!)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _send,
          child: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.resetSend),
        ),
      ],
    );
  }
}
