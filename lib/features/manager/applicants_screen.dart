import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../models/campaign.dart';
import '../../models/worker_profile.dart';

/// Shows everyone who tapped "Bid" on a campaign, so the manager can pick.
/// The filter chips show how rating and label filters will work.
class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({super.key, required this.campaign});

  final Campaign campaign;

  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen> {
  bool _onlyExperienced = false;
  bool _onlyFourStarsUp = false;

  @override
  Widget build(BuildContext context) {
    final applicants = SampleData.applications
        .where((a) => a.campaignId == widget.campaign.id)
        .map((a) => SampleData.workerById(a.workerId))
        .where((w) => !_onlyExperienced || w.isExperienced)
        .where((w) => !_onlyFourStarsUp || w.rating >= 4)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.campaign.title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Experienced only'),
                  selected: _onlyExperienced,
                  onSelected: (v) => setState(() => _onlyExperienced = v),
                ),
                FilterChip(
                  label: const Text('4★ and up'),
                  selected: _onlyFourStarsUp,
                  onSelected: (v) => setState(() => _onlyFourStarsUp = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: applicants.isEmpty
                ? const Center(child: Text('No applicants match yet.'))
                : ListView(
                    children: [for (final w in applicants) _ApplicantTile(w)],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ApplicantTile extends StatelessWidget {
  const _ApplicantTile(this.worker);

  final WorkerProfile worker;

  @override
  Widget build(BuildContext context) {
    final stars = worker.rating == 0 ? 'No ratings yet' : '${worker.rating}★';
    return ListTile(
      leading: CircleAvatar(child: Text(worker.name[0])),
      title: Text(worker.name),
      subtitle: Text(
        '${worker.homeArea} · $stars · '
        '${worker.jobsCompleted} jobs done',
      ),
      trailing: Chip(label: Text(worker.experienceLabel)),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecting workers comes in step 4.')),
      ),
    );
  }
}
