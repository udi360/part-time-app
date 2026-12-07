import 'package:material_ui/material_ui.dart';

/// One place for the app's colours and text styles.
/// Change the seed colour here and the whole app follows.
ThemeData buildAppTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B7A75)),
    useMaterial3: true,
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}
