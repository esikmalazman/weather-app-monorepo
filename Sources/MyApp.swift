import Flow
import SwiftUI

@main struct MyApp: App {
    @State private var flow = AppFlow(container: AppCompositionRoot())

    var body: some Scene {
        WindowGroup {
            flow.root
        }
    }
}
