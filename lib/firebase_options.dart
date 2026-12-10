// Firebase config for the "bookbloom-bfcb9" project (web + Android).
// Written by hand from the Firebase Console values, the same way
// `flutterfire configure` would. These values are public by design;
// the Firestore security rules protect the data.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      _ => throw UnsupportedError(
        'Firebase is only set up for web and Android in this project.',
      ),
    };
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD1ufqWLh75IttXNLJ4QngrarhCGD4q64o',
    appId: '1:945758884852:web:1b3a76094a1cc56b655fa1',
    messagingSenderId: '945758884852',
    projectId: 'bookbloom-bfcb9',
    authDomain: 'bookbloom-bfcb9.firebaseapp.com',
    storageBucket: 'bookbloom-bfcb9.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBb5T99BP-LZt0DvNqToM1vzSkH6swJ1kc',
    appId: '1:945758884852:android:2b4bb6f66ebf8bcc655fa1',
    messagingSenderId: '945758884852',
    projectId: 'bookbloom-bfcb9',
    storageBucket: 'bookbloom-bfcb9.firebasestorage.app',
  );
}
