import SwiftUI
import UIKit

/// Shown when location permission is off.
struct LocationDeniedView: View {
    let onRetry: () -> Void
    @Environment(\.openURL) private var openURL

    var body: some View {
        ContentUnavailableView {
            Label("Location is off", systemImage: "location.slash")
        } description: {
            Text("Turn it on in Settings to see your local forecast.")
        } actions: {
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    openURL(url)
                }
            }
            Button("Try again", action: onRetry)
        }
    }
}
