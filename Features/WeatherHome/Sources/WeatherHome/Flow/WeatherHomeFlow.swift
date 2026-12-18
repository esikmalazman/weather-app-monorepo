import SwiftUI

/// The entry point of the weather home feature.
///
/// How it works:
/// 1. The app builds it with a use case (the source of the forecast data).
/// 2. It chooses the location and shows `WeatherHomeScreen` with that use case.
public struct WeatherHomeFlow: View {
    private let useCase: any WeatherForecastUseCase

    public init(useCase: any WeatherForecastUseCase) {
        self.useCase = useCase
    }

    public var body: some View {
        WeatherHomeScreen(locationName: "Petaling Jaya", useCase: useCase)
    }
}
