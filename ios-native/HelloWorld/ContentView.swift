import SwiftUI

// MARK: - App State
class AppState: ObservableObject {
    @Published var username: String = "john_doe"
    @Published var bio: String = "Software engineer with passion for mobile development"
    @Published var notificationsEnabled: Bool = true
    @Published var emailAlertsEnabled: Bool = false
    @Published var dailyDigestChecked: Bool = true
    @Published var weeklySummaryChecked: Bool = false
    @Published var volumeLevel: Double = 75.0
}

// MARK: - Main Content View
struct ContentView: View {
    @StateObject private var appState = AppState()
    @State private var showBottomSheet = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        NavigationStack {
            TabView {
                ProfileView(appState: appState)
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }

                SettingsView(appState: appState)
                    .tabItem {
                        Label("Settings", systemImage: "gearshape.fill")
                    }

                GalleryView()
                    .tabItem {
                        Label("Gallery", systemImage: "photo.fill")
                    }
            }
            .navigationTitle("Profile & Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Button(action: {
                            alertMessage = "Notifications"
                            showAlert = true
                        }) {
                            Image(systemName: "bell.fill")
                        }

                        Button(action: {
                            alertMessage = "Settings"
                            showAlert = true
                        }) {
                            Image(systemName: "gearshape.fill")
                        }
                    }
                }
            }
            .overlay(alignment: .bottomTrailing) {
                Button(action: {
                    showBottomSheet = true
                }) {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(.white)
                        .frame(width: 56, height: 56)
                        .background(Color.blue)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding()
            }
            .sheet(isPresented: $showBottomSheet) {
                BottomSheetView(isPresented: $showBottomSheet)
                    .presentationDetents([.medium])
            }
            .alert(alertMessage, isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            }
        }
    }
}

// MARK: - Profile View
struct ProfileView: View {
    @ObservedObject var appState: AppState
    @State private var showToast = false
    @State private var toastMessage = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ProfileCard(
                    onEditClick: {
                        toastMessage = "Edit Profile clicked"
                        showToast = true
                    },
                    onShareClick: {
                        toastMessage = "Share clicked"
                        showToast = true
                    }
                )

                Divider().padding(.horizontal)

                ActivityList().padding(.top)

                Spacer(minLength: 16)

                VStack(alignment: .leading, spacing: 12) {
                    Text("User Preferences Form")
                        .font(.headline)
                        .fontWeight(.bold)

                    TextField("Username", text: $appState.username)
                        .textFieldStyle(.roundedBorder)

                    TextField("Bio", text: $appState.bio, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(3...5)

                    Button(action: {
                        toastMessage = "Profile updated!"
                        showToast = true
                    }) {
                        Text("Update")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(8)
                .shadow(radius: 2)
                .padding()

                Spacer(minLength: 80)
            }
        }
        .alert(toastMessage, isPresented: $showToast) {
            Button("OK", role: .cancel) { }
        }
    }
}

// MARK: - Settings View
struct SettingsView: View {
    @ObservedObject var appState: AppState
    @State private var showLoading = true

    var body: some View {
        Group {
            if showLoading {
                VStack {
                    Spacer()
                    ProgressView().scaleEffect(1.5)
                    Spacer()
                }
            } else {
                ScrollView {
                    VStack(spacing: 0) {
                        SettingsPanel(appState: appState).padding(.top)
                        Spacer(minLength: 80)
                    }
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                showLoading = false
            }
        }
    }
}

// MARK: - Gallery View
struct GalleryView: View {
    @State private var showToast = false
    @State private var toastMessage = ""

    var body: some View {
        ScrollView {
            VStack {
                ImageGrid { index in
                    toastMessage = "Photo \(index + 1) clicked"
                    showToast = true
                }
                Spacer(minLength: 80)
            }
        }
        .alert(toastMessage, isPresented: $showToast) {
            Button("OK", role: .cancel) { }
        }
    }
}

// MARK: - Profile Card Component
struct ProfileCard: View {
    var onEditClick: () -> Void
    var onShareClick: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.purple)
                    .frame(width: 80, height: 80)
                Image(systemName: "person.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.white)
            }

            Text("John Doe")
                .font(.title2)
                .fontWeight(.bold)

            Text("Software Developer")
                .font(.body)
                .foregroundColor(.gray)

            Divider()

            Text("Email: john@example.com")
                .font(.subheadline)

            Text("Location: San Francisco, CA")
                .font(.subheadline)

            HStack(spacing: 16) {
                Button(action: onEditClick) {
                    Text("Edit Profile")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Button(action: onShareClick) {
                    Text("Share")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(Color(UIColor.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 4)
        .padding()
    }
}

// MARK: - Activity List Component
struct ActivityList: View {
    let activities = [
        "Completed task: Update documentation",
        "Added 5 new photos",
        "Changed password",
        "Updated profile picture"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Recent Activity")
                .font(.headline)
                .fontWeight(.bold)
                .padding(.horizontal)

            VStack(alignment: .leading, spacing: 12) {
                ForEach(activities, id: \.self) { activity in
                    HStack(alignment: .top, spacing: 8) {
                        Text("•")
                        Text(activity)
                            .font(.subheadline)
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(UIColor.systemBackground))
            .cornerRadius(8)
            .shadow(radius: 2)
            .padding(.horizontal)
        }
    }
}

// MARK: - Settings Panel Component
struct SettingsPanel: View {
    @ObservedObject var appState: AppState

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Settings Panel")
                .font(.headline)
                .fontWeight(.bold)
                .padding(.horizontal)

            VStack(spacing: 12) {
                HStack {
                    Image(systemName: "bell.fill")
                        .frame(width: 24)
                    Text("Notifications")
                    Spacer()
                    Toggle("", isOn: $appState.notificationsEnabled)
                        .labelsHidden()
                }

                Divider()

                HStack {
                    Image(systemName: "envelope.fill")
                        .frame(width: 24)
                    Text("Email Alerts")
                    Spacer()
                    Toggle("", isOn: $appState.emailAlertsEnabled)
                        .labelsHidden()
                }

                Divider()

                Toggle(isOn: $appState.dailyDigestChecked) {
                    Text("Daily Digest")
                }

                Toggle(isOn: $appState.weeklySummaryChecked) {
                    Text("Weekly Summary")
                }

                Divider()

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
            .background(Color(UIColor.systemBackground))
            .cornerRadius(8)
            .shadow(radius: 2)
            .padding(.horizontal)
        }
    }
}

// MARK: - Image Grid Component
struct ImageGrid: View {
    var onImageClick: (Int) -> Void

    let colors: [Color] = [
        .pink, .purple, .blue, .cyan, .green, .orange
    ]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(0..<6, id: \.self) { index in
                Button(action: { onImageClick(index) }) {
                    ZStack {
                        Rectangle()
                            .fill(colors[index])
                            .aspectRatio(1, contentMode: .fit)

                        VStack {
                            Image(systemName: "photo.fill")
                                .font(.system(size: 32))
                                .foregroundColor(.white)
                            Text("Photo \(index + 1)")
                                .font(.caption)
                                .foregroundColor(.white)
                        }
                    }
                    .cornerRadius(8)
                    .shadow(radius: 2)
                }
            }
        }
        .padding()
    }
}

// MARK: - Bottom Sheet View
struct BottomSheetView: View {
    @Binding var isPresented: Bool
    @State private var showToast = false
    @State private var toastMessage = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Add New Item")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)

            Divider()

            Button(action: {
                toastMessage = "Create Task"
                showToast = true
                isPresented = false
            }) {
                HStack {
                    Text("• Create Task")
                    Spacer()
                }
            }
            .buttonStyle(.plain)

            Button(action: {
                toastMessage = "Upload Photo"
                showToast = true
                isPresented = false
            }) {
                HStack {
                    Text("• Upload Photo")
                    Spacer()
                }
            }
            .buttonStyle(.plain)

            Button(action: {
                toastMessage = "Add Note"
                showToast = true
                isPresented = false
            }) {
                HStack {
                    Text("• Add Note")
                    Spacer()
                }
            }
            .buttonStyle(.plain)

            Spacer()

            Button(action: {
                isPresented = false
            }) {
                Text("Cancel")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            Spacer(minLength: 32)
        }
        .padding()
        .alert(toastMessage, isPresented: $showToast) {
            Button("OK", role: .cancel) { }
        }
    }
}
