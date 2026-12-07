import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'firebase_options.dart';

/// The app starts here.
///
/// We try to connect to Firebase first. Until you run `flutterfire configure`
/// (see README.md), this fails on purpose and the app still opens, showing a
/// small "Firebase not connected yet" banner so you know what is missing.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } catch (error) {
    debugPrint('Firebase is not set up yet: $error');
  }

  runApp(PartTimeApp(firebaseReady: firebaseReady));
}
