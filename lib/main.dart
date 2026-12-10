import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/data/data_providers.dart';
import 'features/auth/auth_providers.dart';
import 'features/auth/auth_repository.dart';
import 'features/auth/user_profile_repository.dart';
import 'features/settings/settings_notifier.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  AuthRepository auth;
  UserProfileRepository profiles;
  FirebaseFirestore? firestore;
  var demo = false;
  String? demoReason;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    auth = FirebaseAuthRepository(FirebaseAuth.instance);
    firestore = FirebaseFirestore.instance;
    profiles = FirestoreUserProfileRepository(firestore);
  } catch (e) {
    // No firebase_options.dart yet (see docs/DECISIONS.md): demo mode.
    debugPrint('Firebase not available, starting in demo mode: $e');
    auth = LocalAuthRepository(delay: const Duration(milliseconds: 600));
    profiles = LocalUserProfileRepository();
    demo = true;
    demoReason = 'Firebase error: $e';
  }

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        authRepositoryProvider.overrideWithValue(auth),
        userProfileRepositoryProvider.overrideWithValue(profiles),
        demoModeProvider.overrideWithValue(demo),
        demoReasonProvider.overrideWithValue(demoReason),
        if (firestore != null) firestoreProvider.overrideWithValue(firestore),
      ],
      child: const BookbloomApp(),
    ),
  );
}
