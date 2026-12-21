import Flow
import Location
import Networking
import SwiftUI
import WeatherHome

/// The one place that knows the concrete types and wires them into the flows.
struct AppCompositionRoot: AppDIContainer {
    func makeWeatherHomeFlow(navigator: AppNavigating) -> AnyView {
        AnyView(WeatherHomeFlow(apiClient: .dataGovMY, locationProvider: DeviceLocationProvider()))
    }
}
