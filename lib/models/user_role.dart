/// The two kinds of people who use the app.
enum UserRole {
  /// Posts vacancies for a campaign and picks workers.
  manager,

  /// Looks for part-time jobs and taps "Bid" to apply.
  worker;

  String get label => switch (this) {
    UserRole.manager => 'Campaign manager',
    UserRole.worker => 'Part-timer',
  };
}
