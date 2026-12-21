import SwiftUI
import UIKit

/// A button that opens this app's page in the system Settings.
public struct OpenSettingsButton: View {
    @Environment(\.openURL) private var openURL

    public init() {}

    public var body: some View {
        Button("Open Settings") {
            if let url = URL(string: UIApplication.openSettingsURLString) {
                openURL(url)
            }
        }
    }
}
