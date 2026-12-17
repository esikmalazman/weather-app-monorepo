import Flow
import Foundation
import SwiftUI
import WeatherHome

/// The one place that knows the concrete types and wires them into the flows.
struct AppCompositionRoot: AppDIContainer {
    func makeWeatherHomeFlow(navigator: AppNavigating) -> AnyView {
        AnyView(WeatherHomeFlow(useCase: StubWeatherForecastUseCase()))
    }
}

// Replaced by a live use case in Step 5.
private struct StubWeatherForecastUseCase: GetWeatherForecastUseCase {
    private struct UnknownLocationError: Error {}

    func getWeatherForecast(locationID: String) async throws -> WeatherForecast {
        guard locationID == "Tn076" else { throw UnknownLocationError() }

        let dateFormat = Date.ISO8601FormatStyle().year().month().day().dateSeparator(.dash)
        let days = try (16...20).map { day in
            WeatherForecast.Day(
                date: try dateFormat.parse("2026-12-\(day)"),
                summary: "Ribut petir",
                minimumCelsius: 24,
                maximumCelsius: 33
            )
        }
        return WeatherForecast(locationName: "Petaling Jaya", days: days)
    }
}
