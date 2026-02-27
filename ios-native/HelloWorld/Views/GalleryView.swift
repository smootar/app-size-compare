import SwiftUI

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
