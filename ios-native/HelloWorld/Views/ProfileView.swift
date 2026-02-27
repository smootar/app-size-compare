import SwiftUI

struct ProfileView: View {
    @ObservedObject var appState: AppState
    @State private var showToast = false
    @State private var toastMessage = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Profile Card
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

                Divider()
                    .padding(.horizontal)

                // Activity List
                ActivityList()
                    .padding(.top)

                Spacer(minLength: 16)

                // User Preferences Form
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
                .background(Color(.systemBackground))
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
