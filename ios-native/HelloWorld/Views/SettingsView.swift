import SwiftUI

struct SettingsView: View {
    @ObservedObject var appState: AppState
    @State private var showLoading = true

    var body: some View {
        Group {
            if showLoading {
                VStack {
                    Spacer()
                    ProgressView()
                        .scaleEffect(1.5)
                    Spacer()
                }
            } else {
                ScrollView {
                    VStack(spacing: 0) {
                        SettingsPanel(appState: appState)
                            .padding(.top)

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
