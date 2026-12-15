import SwiftUI
import DSCuacaKit
import Networking
import Flow


@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

#warning("""
TODO:
1. At root, we only inject dependencies ie ds, flow, networking
2. The specific features only visible in specific packages and triggered by flow
""")
