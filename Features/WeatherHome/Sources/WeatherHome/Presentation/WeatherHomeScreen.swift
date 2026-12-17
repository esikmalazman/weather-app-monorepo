import DSCuacaKit
import SwiftUI

/// The forecast screen for an already selected location.
public struct WeatherHomeScreen: View {
    @State private var viewModel: WeatherHomeViewModel
    @State private var retryCount = 0

    public init(locationID: String, useCase: any GetWeatherForecastUseCase) {
        _viewModel = State(initialValue: WeatherHomeViewModel(locationID: locationID, useCase: useCase))
    }

    public var body: some View {
        Group {
            switch viewModel.state {
            case .loading:
                ProgressView("Loading forecast")
            case .loaded(let content):
                forecastView(content)
            case .empty:
                ContentUnavailableView("No forecast available", systemImage: "cloud")
            case .failed:
                ContentUnavailableView {
                    Label("Couldn’t load the forecast", systemImage: "exclamationmark.triangle")
                } actions: {
                    Button("Try again") { retryCount += 1 }
                }
            }
        }
        .task(id: retryCount) {
            await viewModel.loadForecast()
        }
    }

    private func forecastView(_ content: WeatherHomeDisplayContent) -> some View {
        ScrollView {
            CurrentWeatherHero(
                location: content.hero.location,
                date: content.hero.date,
                temperature: content.hero.temperature,
                condition: content.hero.condition,
                symbolName: content.hero.symbolName
            )

            VStack(alignment: .leading, spacing: Spacing.space4) {
                Text("Daily forecast")
                    .font(Typography.font(.s21, weight: .bold, relativeTo: .title3))
                    .accessibilityAddTraits(.isHeader)

                ForEach(content.rows) { row in
                    DailyForecastRow(
                        day: row.day,
                        condition: row.condition,
                        symbolName: row.symbolName,
                        temperatureRange: row.temperatureRange
                    )
                }
            }
            .padding(.horizontal, Spacing.space24)
            .padding(.vertical, Spacing.space16)
        }
    }
}

//#Preview {
//    WeatherHomeView(locationID: "", useCase: <#T##any GetWeatherForecastUseCase#>)
//}
