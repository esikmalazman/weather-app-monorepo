import DSCuacaKit
import Location
import SwiftUI

/// The forecast screen for an already selected location.
public struct WeatherHomeScreen: View {
    @State private var viewModel: WeatherHomeViewModel

    public init(
        locationProvider: any DeviceLocationProviding,
        useCase: any WeatherForecastUseCase
    ) {
        _viewModel = State(
            initialValue: WeatherHomeViewModel(
                locationProvider: locationProvider,
                useCase: useCase
            )
        )
    }

    public var body: some View {
        content
            .task {
                await viewModel.loadForecast()
            }
    }

    private var content: some View {
        Group {
            switch viewModel.state {
            case .loading:
                ProgressView("Loading forecast")
            case .loaded(let content):
                forecastView(content)
            case .empty:
                pullToRefresh {
                    ContentUnavailableView("No forecast available", systemImage: "cloud")
                }
            case .failed:
                pullToRefresh {
                    ContentUnavailableView {
                        Label("Couldn’t load the forecast", systemImage: "exclamationmark.triangle")
                    } actions: {
                        Button("Try again") { Task { await viewModel.loadForecast() } }
                    }
                }
            case .locationDenied:
                pullToRefresh {
                    LocationDeniedView { Task { await viewModel.loadForecast() } }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// Wraps a non-scrolling state in a full-height scroll view so it can be pulled to refresh too.
    private func pullToRefresh<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        ScrollView {
            content()
                .containerRelativeFrame(.vertical)
        }
        .refreshable { await viewModel.loadForecast(showsLoading: false) }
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
        .refreshable { await viewModel.loadForecast(showsLoading: false) }
    }
}
