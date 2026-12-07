import 'package:material_ui/material_ui.dart';

import '../../core/formatters.dart';
import '../../models/campaign.dart';

/// A tile that shows one vacancy. Used on both the manager and worker side.
class CampaignCard extends StatelessWidget {
  const CampaignCard({super.key, required this.campaign, this.trailing});

  final Campaign campaign;

  /// Optional button on the right, for example "Bid".
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = campaign;
    final pay = c.payType == PayType.perHour
        ? '${formatLkr(c.payAmount)} / hour'
        : '${formatLkr(c.payAmount)} / job';
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.title, style: Theme.of(context).textTheme.titleMedium),
                  Text(c.company),
                  const SizedBox(height: 8),
                  Text('📍 ${c.location}   🕘 ${formatDateTime(c.startsAt)}'),
                  Text('💰 $pay'),
                  const SizedBox(height: 4),
                  c.isFilled
                      ? const Chip(label: Text('Filled'))
                      : Text('${c.spotsLeft} of ${c.headcount} spots left'),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
