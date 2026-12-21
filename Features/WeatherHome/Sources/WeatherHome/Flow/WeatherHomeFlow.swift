import Location
import Networking
import SwiftUI

/// The entry point of the weather home feature.
///
/// How it works:
/// 1. The app creates it with an API client and a location provider.
/// 2. `body` builds the root screen with `makeWeatherHomeScreen`.
/// A new screen adds another `make...` method here.
public struct WeatherHomeFlow: View {
    private let apiClient: APIClient
    private let locationProvider: any DeviceLocationProviding

    public init(
        apiClient: APIClient,
        locationProvider: any DeviceLocationProviding
    ) {
        self.apiClient = apiClient
        self.locationProvider = locationProvider
    }

    public var body: some View {
        makeWeatherHomeScreen()
    }

    private func makeWeatherHomeScreen() -> WeatherHomeScreen {
        let useCase = WeatherForecastImplementor(client: apiClient)
        return WeatherHomeScreen(
            locationProvider: locationProvider,
            useCase: useCase
        )
    }
}
