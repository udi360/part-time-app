/// How the manager pays: by the hour or a fixed amount for the whole job.
enum PayType { perHour, perJob }

/// A vacancy posted by a campaign manager.
///
/// Later this will be saved in Firestore in a `campaigns` collection
/// (see docs/data-model.md). For now we use sample data.
class Campaign {
  const Campaign({
    required this.id,
    required this.managerId,
    required this.title,
    required this.company,
    required this.jobType,
    required this.location,
    required this.startsAt,
    required this.endsAt,
    required this.payType,
    required this.payAmount,
    required this.headcount,
    required this.budget,
    this.filledCount = 0,
    this.description = '',
  });

  final String id;
  final String managerId;
  final String title;
  final String company;
  final String jobType;
  final String location;
  final DateTime startsAt;
  final DateTime endsAt;

  /// Only the manager sets the pay. Workers see it and apply at this rate.
  final PayType payType;
  final double payAmount;

  /// How many workers are needed, and how many are already selected.
  final int headcount;
  final int filledCount;

  /// Total money the manager plans to spend (in Sri Lankan rupees).
  final double budget;
  final String description;

  bool get isFilled => filledCount >= headcount;
  int get spotsLeft => (headcount - filledCount).clamp(0, headcount);
}
