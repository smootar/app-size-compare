import SwiftUI

struct ProfileCard: View {
    var onEditClick: () -> Void
    var onShareClick: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            // Profile Image Placeholder
            ZStack {
                Circle()
                    .fill(Color.purple)
                    .frame(width: 80, height: 80)
                Image(systemName: "person.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.white)
            }

            // Name
            Text("John Doe")
                .font(.title2)
                .fontWeight(.bold)

            // Title
            Text("Software Developer")
                .font(.body)
                .foregroundColor(.gray)

            Divider()

            // Email
            Text("Email: john@example.com")
                .font(.subheadline)

            // Location
            Text("Location: San Francisco, CA")
                .font(.subheadline)

            // Buttons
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
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 4)
        .padding()
    }
}
