import SwiftUI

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
            .background(Color(.systemBackground))
            .cornerRadius(8)
            .shadow(radius: 2)
            .padding(.horizontal)
        }
    }
}
