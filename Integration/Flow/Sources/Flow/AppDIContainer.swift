import SwiftUI

/// Creates the app's flows. The app target provides the real implementation.
public protocol AppDIContainer {
    func makeWeatherHomeFlow(navigator: AppNavigating) -> AnyView
}

/// Lets a flow ask the app to go to another screen.
@MainActor
public protocol AppNavigating: AnyObject {
    func navigate(to step: AppStep)
}
