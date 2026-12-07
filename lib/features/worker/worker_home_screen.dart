import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../models/campaign.dart';
import '../shared/campaign_card.dart';
import '../shared/coming_soon.dart';

/// Home for part-timers, with four tabs at the bottom.
class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  int _tab = 0;

  static const _titles = ['Find jobs', 'My bids', 'Chats', 'My profile'];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _FindJobsTab(),
      const _MyBidsTab(),
      const ComingSoon(
        title: 'Group chats',
        note:
            'When a manager selects you, you join their campaign chat. Step 5.',
      ),
      const ComingSoon(
        title: 'My profile',
        note: 'Your details, preferred areas and job types. Step 2.',
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_tab])),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), label: 'Jobs'),
          NavigationDestination(
            icon: Icon(Icons.how_to_reg_outlined),
            label: 'Bids',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_outlined),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _FindJobsTab extends StatelessWidget {
  const _FindJobsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        for (final c in SampleData.campaigns)
          CampaignCard(
            campaign: c,
            trailing: c.isFilled
                ? null
                : FilledButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Bidding comes in step 4.')),
                    ),
                    child: const Text('Bid'),
                  ),
          ),
      ],
    );
  }
}

class _MyBidsTab extends StatelessWidget {
  const _MyBidsTab();

  @override
  Widget build(BuildContext context) {
    final myCampaignIds = SampleData.applications
        .where((a) => a.workerId == SampleData.currentWorkerId)
        .map((a) => a.campaignId)
        .toSet();
    final List<Campaign> mine = SampleData.campaigns
        .where((c) => myCampaignIds.contains(c.id))
        .toList();
    if (mine.isEmpty) {
      return const Center(child: Text('You have not bid on any jobs yet.'));
    }
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [for (final c in mine) CampaignCard(campaign: c)],
    );
  }
}
