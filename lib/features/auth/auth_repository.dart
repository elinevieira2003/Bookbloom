import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'app_user.dart';

/// Reasons an auth action can fail. The UI turns each into a friendly,
/// translated sentence; raw exception text is never shown (spec §8.1).
enum AuthFailure {
  invalidEmail,
  wrongCredentials,
  emailInUse,
  weakPassword,
  network,
  tooManyRequests,
  userDisabled,
  popupBlocked,
  providerDisabled,

  /// The person closed the Google window. Not an error worth showing.
  cancelled,
  unknown,
}

class AuthException implements Exception {
  const AuthException(this.failure);
  final AuthFailure failure;

  @override
  String toString() => 'AuthException($failure)';
}

/// What happened to the guest's data after signing in.
enum SignInResult {
  /// Normal sign-in (no guest before).
  ok,

  /// Guest account upgraded: books are kept.
  guestLinked,

  /// The account already existed, so we signed into it. Guest data was not
  /// merged (spec §3.1), and the UI tells the person.
  guestNotMerged,
}

/// Everything the app needs from authentication.
abstract class AuthRepository {
  Stream<AppUser?> authStateChanges();
  AppUser? get currentUser;

  Future<SignInResult> signInWithEmail(String email, String password);
  Future<SignInResult> createAccount(String email, String password);
  Future<SignInResult> signInWithGoogle();
  Future<void> continueAsGuest();
  Future<void> sendPasswordReset(String email);
  Future<void> signOut();
}

/// Maps Firebase error codes to [AuthFailure].
AuthFailure failureFromCode(String code) => switch (code) {
  'invalid-email' || 'missing-email' => AuthFailure.invalidEmail,
  'wrong-password' ||
  'user-not-found' ||
  'invalid-credential' ||
  'invalid-login-credentials' ||
  'missing-password' => AuthFailure.wrongCredentials,
  'email-already-in-use' => AuthFailure.emailInUse,
  'weak-password' => AuthFailure.weakPassword,
  'network-request-failed' => AuthFailure.network,
  'too-many-requests' => AuthFailure.tooManyRequests,
  'user-disabled' => AuthFailure.userDisabled,
  'popup-blocked' => AuthFailure.popupBlocked,
  'operation-not-allowed' ||
  'admin-restricted-operation' => AuthFailure.providerDisabled,
  'popup-closed-by-user' ||
  'cancelled-popup-request' ||
  'web-context-canceled' ||
  'canceled' => AuthFailure.cancelled,
  _ => AuthFailure.unknown,
};

/// Real implementation on Firebase Authentication.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth);
  final FirebaseAuth _auth;

  static AppUser? _map(User? u) => u == null
      ? null
      : AppUser(
          uid: u.uid,
          isGuest: u.isAnonymous,
          email: u.email,
          displayName: u.displayName,
          photoUrl: u.photoURL,
        );

  @override
  Stream<AppUser?> authStateChanges() => _auth.userChanges().map(_map);

  @override
  AppUser? get currentUser => _map(_auth.currentUser);

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      debugPrint('Auth error: ${e.code}');
      throw AuthException(failureFromCode(e.code));
    }
  }

  bool get _isGuest => _auth.currentUser?.isAnonymous ?? false;

  @override
  Future<SignInResult> signInWithEmail(String email, String password) => _guard(
    () async {
      // Signing into an existing account cannot keep guest data.
      final wasGuest = _isGuest;
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return wasGuest ? SignInResult.guestNotMerged : SignInResult.ok;
    },
  );

  @override
  Future<SignInResult> createAccount(String email, String password) =>
      _guard(() async {
        final guest = _auth.currentUser;
        if (guest != null && guest.isAnonymous) {
          // Upgrade the guest: same uid, so all their books stay.
          await guest.linkWithCredential(
            EmailAuthProvider.credential(email: email, password: password),
          );
          await guest.reload();
          return SignInResult.guestLinked;
        }
        await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        return SignInResult.ok;
      });

  @override
  Future<SignInResult> signInWithGoogle() => _guard(() async {
    final provider = GoogleAuthProvider();
    final guest = _auth.currentUser;
    if (guest != null && guest.isAnonymous) {
      try {
        if (kIsWeb) {
          await guest.linkWithPopup(provider);
        } else {
          await guest.linkWithProvider(provider);
        }
        await guest.reload();
        return SignInResult.guestLinked;
      } on FirebaseAuthException catch (e) {
        if (e.code != 'credential-already-in-use' &&
            e.code != 'email-already-in-use') {
          rethrow;
        }
        // This Google account already has its own data: sign into it.
        if (e.credential != null) {
          await _auth.signInWithCredential(e.credential!);
        } else {
          await _googleSignIn(provider);
        }
        return SignInResult.guestNotMerged;
      }
    }
    await _googleSignIn(provider);
    return SignInResult.ok;
  });

  Future<void> _googleSignIn(GoogleAuthProvider provider) => kIsWeb
      ? _auth.signInWithPopup(provider)
      : _auth.signInWithProvider(provider);

  @override
  Future<void> continueAsGuest() => _guard(_auth.signInAnonymously);

  @override
  Future<void> sendPasswordReset(String email) =>
      _guard(() => _auth.sendPasswordResetEmail(email: email));

  @override
  Future<void> signOut() => _auth.signOut();
}

/// In-memory auth used when Firebase is not configured yet ("demo mode")
/// and in tests. Accounts live only until the page is reloaded.
class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository({this.delay = Duration.zero});

  /// Artificial delay so loading states can be seen in demo mode.
  final Duration delay;

  Future<void> _wait() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
  }

  final _accounts = <String, ({String password, String uid})>{};
  final _controller = StreamController<AppUser?>.broadcast();
  AppUser? _current;
  int _nextId = 1;

  @override
  AppUser? get currentUser => _current;

  @override
  Stream<AppUser?> authStateChanges() async* {
    yield _current;
    yield* _controller.stream;
  }

  void _set(AppUser? user) {
    _current = user;
    _controller.add(user);
  }

  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  void _checkEmail(String email) {
    if (!_emailPattern.hasMatch(email)) {
      throw const AuthException(AuthFailure.invalidEmail);
    }
  }

  @override
  Future<SignInResult> signInWithEmail(String email, String password) async {
    await _wait();
    _checkEmail(email);
    final account = _accounts[email.toLowerCase()];
    if (account == null || account.password != password) {
      throw const AuthException(AuthFailure.wrongCredentials);
    }
    final wasGuest = _current?.isGuest ?? false;
    _set(AppUser(uid: account.uid, isGuest: false, email: email));
    return wasGuest ? SignInResult.guestNotMerged : SignInResult.ok;
  }

  @override
  Future<SignInResult> createAccount(String email, String password) async {
    await _wait();
    _checkEmail(email);
    if (_accounts.containsKey(email.toLowerCase())) {
      throw const AuthException(AuthFailure.emailInUse);
    }
    if (password.length < 6) {
      throw const AuthException(AuthFailure.weakPassword);
    }
    final guest = _current;
    final linking = guest != null && guest.isGuest;
    final uid = linking ? guest.uid : 'local-${_nextId++}';
    _accounts[email.toLowerCase()] = (password: password, uid: uid);
    _set(AppUser(uid: uid, isGuest: false, email: email));
    return linking ? SignInResult.guestLinked : SignInResult.ok;
  }

  @override
  Future<SignInResult> signInWithGoogle() async {
    await _wait();
    // No Google in demo mode; explain that the provider is not set up.
    throw const AuthException(AuthFailure.providerDisabled);
  }

  @override
  Future<void> continueAsGuest() async {
    await _wait();
    _set(AppUser(uid: 'local-${_nextId++}', isGuest: true));
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    await _wait();
    _checkEmail(email);
  }

  @override
  Future<void> signOut() async => _set(null);
}
