import 'package:material_ui/material_ui.dart';

import 'core/theme.dart';
import 'features/welcome/role_select_screen.dart';

/// The root widget: sets the app name, colours and the first screen.
class PartTimeApp extends StatelessWidget {
  const PartTimeApp({super.key, required this.firebaseReady});

  /// True once Firebase is connected (see README.md, step 5).
  final bool firebaseReady;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Part Time',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: RoleSelectScreen(firebaseReady: firebaseReady),
    );
  }
}
