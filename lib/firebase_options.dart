// PLACEHOLDER FILE.
//
// Running `flutterfire configure` (step 5 in README.md) replaces this whole
// file with your real Firebase settings. Until then, the app runs without
// Firebase and shows a "Firebase not connected yet" banner.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    throw UnsupportedError(
      'Firebase is not configured yet. Run `flutterfire configure` '
      '(see README.md, step 5).',
    );
  }
}
