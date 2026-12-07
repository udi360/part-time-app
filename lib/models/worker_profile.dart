/// A part-timer's profile, shown to managers when they apply.
class WorkerProfile {
  const WorkerProfile({
    required this.id,
    required this.name,
    required this.homeArea,
    this.preferredLocations = const [],
    this.preferredJobTypes = const [],
    this.rating = 0,
    this.jobsCompleted = 0,
    this.about = '',
  });

  final String id;
  final String name;
  final String homeArea;
  final List<String> preferredLocations;
  final List<String> preferredJobTypes;

  /// Average stars from 0 to 5. Zero means no ratings yet.
  final double rating;
  final int jobsCompleted;
  final String about;

  /// The "new" or "experienced" label managers see.
  /// Five finished jobs is a starting rule; we can tune it later.
  bool get isExperienced => jobsCompleted >= 5;
  String get experienceLabel => isExperienced ? 'Experienced' : 'New';
}
