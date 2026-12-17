import Foundation
import Playgrounds
import SwiftUI
import WeatherHome

struct ContentView: View {
    var body: some View {
        WeatherHomeScreen(locationID: "Tn076", useCase: SampleWeatherForecastUseCase())
    }
}

#warning("TODO: replace this with flow")
private struct SampleWeatherForecastUseCase: GetWeatherForecastUseCase {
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

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
