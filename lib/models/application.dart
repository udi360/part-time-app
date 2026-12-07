/// Where a worker's bid is in the process.
enum ApplicationStatus { applied, selected, notSelected }

/// A worker tapping "Bid" on a campaign creates one of these.
class JobApplication {
  const JobApplication({
    required this.id,
    required this.campaignId,
    required this.workerId,
    required this.appliedAt,
    this.status = ApplicationStatus.applied,
  });

  final String id;
  final String campaignId;
  final String workerId;
  final DateTime appliedAt;
  final ApplicationStatus status;
}
