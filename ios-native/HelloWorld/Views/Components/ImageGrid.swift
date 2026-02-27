import SwiftUI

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
