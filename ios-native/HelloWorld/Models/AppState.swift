import SwiftUI

class AppState: ObservableObject {
    // User Profile
    @Published var username: String = "john_doe"
    @Published var bio: String = "Software engineer with passion for mobile development"

    // Settings
    @Published var notificationsEnabled: Bool = true
    @Published var emailAlertsEnabled: Bool = false
    @Published var dailyDigestChecked: Bool = true
    @Published var weeklySummaryChecked: Bool = false
    @Published var volumeLevel: Double = 75.0

    // UI State
    @Published var showBottomSheet: Bool = false
    @Published var showAlertDialog: Bool = false
    @Published var isLoading: Bool = false
}
