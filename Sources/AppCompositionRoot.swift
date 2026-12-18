import Flow
import Networking
import SwiftUI
import WeatherHome

/// The one place that knows the concrete types and wires them into the flows.
struct AppCompositionRoot: AppDIContainer {
    private let apiClient = APIClient.dataGovMY

    func makeWeatherHomeFlow(navigator: AppNavigating) -> AnyView {
        AnyView(
            WeatherHomeFlow(
                useCase: WeatherForecastImplementor(
                    client: apiClient
                )
            )
        )
    }
}
