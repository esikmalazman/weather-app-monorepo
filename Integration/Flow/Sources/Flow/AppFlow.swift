import Observation
import SwiftUI

/// Decides which screen the app shows, and builds it through the container.
///
/// How it works:
/// 1. `step` holds the current destination. SwiftUI redraws when it changes.
/// 2. `AppFlowView` shows the screen for `step`, built by the container.
/// 3. A child flow calls `navigate(to:)` to change `step` and move to another screen.
@MainActor
@Observable
public final class AppFlow: AppNavigating {
    /// The screen currently shown.
    var step: AppStep = .showWeatherHome

    /// Ignore observation on this property because it never changes.
    @ObservationIgnored private let container: AppDIContainer

    public init(container: AppDIContainer) {
        self.container = container
    }

    public var root: some View {
        AppFlowView(flow: self)
    }

    public func navigate(to step: AppStep) {
        self.step = step
    }

    func makeWeatherHome() -> AnyView {
        container.makeWeatherHomeFlow(navigator: self)
    }
}

/// The SwiftUI view for `AppFlow`. It displays the screen that matches `AppFlow.step`.
struct AppFlowView: View {
    let flow: AppFlow

    var body: some View {
        switch flow.step {
        case .showWeatherHome:
            flow.makeWeatherHome()
        }
    }
}
