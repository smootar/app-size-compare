class AppState {
  String username;
  String bio;
  bool notificationsEnabled;
  bool emailAlertsEnabled;
  bool dailyDigestChecked;
  bool weeklySummaryChecked;
  double volumeLevel;

  AppState({
    this.username = 'john_doe',
    this.bio = 'Software engineer with passion for mobile development',
    this.notificationsEnabled = true,
    this.emailAlertsEnabled = false,
    this.dailyDigestChecked = true,
    this.weeklySummaryChecked = false,
    this.volumeLevel = 75.0,
  });
}
