import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../shared/campaign_card.dart';
import '../shared/coming_soon.dart';
import 'applicants_screen.dart';

/// Home for campaign managers, with three tabs at the bottom.
class ManagerHomeScreen extends StatefulWidget {
  const ManagerHomeScreen({super.key});

  @override
  State<ManagerHomeScreen> createState() => _ManagerHomeScreenState();
}

class _ManagerHomeScreenState extends State<ManagerHomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _MyCampaignsTab(),
      const ComingSoon(
        title: 'Group chats',
        note: 'One chat per campaign with the workers you select. Step 5.',
      ),
      const ComingSoon(
        title: 'Company profile',
        note: 'Your company details and sign-out. Step 2.',
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('My campaigns')),
      body: pages[_tab],
      floatingActionButton: _tab == 0
          ? FloatingActionButton.extended(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Posting a vacancy comes in step 3.'),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Post vacancy'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            label: 'Campaigns',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_outlined),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.business_outlined),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _MyCampaignsTab extends StatelessWidget {
  const _MyCampaignsTab();

  @override
  Widget build(BuildContext context) {
    final mine = SampleData.campaigns
        .where((c) => c.managerId == SampleData.currentManagerId)
        .toList();
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 96),
      children: [
        for (final c in mine)
          InkWell(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ApplicantsScreen(campaign: c)),
            ),
            child: CampaignCard(campaign: c),
          ),
      ],
    );
  }
}
