import SwiftUI

struct SettingsPanel: View {
    @ObservedObject var appState: AppState

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Settings Panel")
                .font(.headline)
                .fontWeight(.bold)
                .padding(.horizontal)

            VStack(spacing: 12) {
                // Notifications Toggle
                HStack {
                    Image(systemName: "bell.fill")
                        .frame(width: 24)
                    Text("Notifications")
                    Spacer()
                    Toggle("", isOn: $appState.notificationsEnabled)
                        .labelsHidden()
                }

                Divider()

                // Email Alerts Toggle
                HStack {
                    Image(systemName: "envelope.fill")
                        .frame(width: 24)
                    Text("Email Alerts")
                    Spacer()
                    Toggle("", isOn: $appState.emailAlertsEnabled)
                        .labelsHidden()
                }

                Divider()

                // Daily Digest Checkbox
                Toggle(isOn: $appState.dailyDigestChecked) {
                    Text("Daily Digest")
                }

                // Weekly Summary Checkbox
                Toggle(isOn: $appState.weeklySummaryChecked) {
                    Text("Weekly Summary")
                }

                Divider()

                // Volume Slider
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "speaker.wave.2.fill")
                            .frame(width: 24)
                        Text("Volume")
                        Spacer()
                        Text("\(Int(appState.volumeLevel))%")
                            .fontWeight(.bold)
                    }
                    Slider(value: $appState.volumeLevel, in: 0...100, step: 1)
                }

                Divider()

                // Storage Progress Bar
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "internaldrive.fill")
                            .frame(width: 24)
                        Text("Storage Used")
                        Spacer()
                        Text("65%")
                            .fontWeight(.bold)
                    }
                    ProgressView(value: 0.65)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(8)
            .shadow(radius: 2)
            .padding(.horizontal)
        }
    }
}
