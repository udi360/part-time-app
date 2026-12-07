import 'package:material_ui/material_ui.dart';

import '../../models/user_role.dart';
import '../manager/manager_home_screen.dart';
import '../worker/worker_home_screen.dart';

/// First screen: "Are you hiring or looking for work?"
///
/// Later, sign-in (Firebase Auth) comes before this, and the choice is saved
/// to the user's account so they only pick once.
class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key, required this.firebaseReady});

  final bool firebaseReady;

  void _open(BuildContext context, UserRole role) {
    final Widget home = switch (role) {
      UserRole.manager => const ManagerHomeScreen(),
      UserRole.worker => const WorkerHomeScreen(),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => home));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!firebaseReady)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Firebase not connected yet. The app works with sample '
                    'data for now. See README.md, step 5.',
                  ),
                ),
              const Spacer(),
              Icon(
                Icons.work_outline,
                size: 72,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Part Time',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text(
                'Campaign jobs across Sri Lanka',
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton.icon(
                key: const Key('role-manager'),
                onPressed: () => _open(context, UserRole.manager),
                icon: const Icon(Icons.campaign_outlined),
                label: const Text('I am hiring (campaign manager)'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('role-worker'),
                onPressed: () => _open(context, UserRole.worker),
                icon: const Icon(Icons.person_search_outlined),
                label: const Text('I want part-time work'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
