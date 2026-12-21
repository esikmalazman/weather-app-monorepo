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
                EmptyStateView(
                    systemImage: "cloud",
                    title: "No forecast available",
                    onRefresh: refresh
                )
            case .failed:
                EmptyStateView(
                    systemImage: "exclamationmark.triangle",
                    title: "Couldn’t load the forecast",
                    onRefresh: refresh
                ) {
                    Button("Try again") { Task { await viewModel.loadForecast() } }
                }
            case .locationDenied:
                EmptyStateView(
                    systemImage: "location.slash",
                    title: "Location is off",
                    message: "Turn it on in Settings to see your local forecast.",
                    onRefresh: refresh
                ) {
                    OpenSettingsButton()
                    Button("Try again") { Task { await viewModel.loadForecast() } }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// Keeps the current content visible while reloading.
    private func refresh() async {
        await viewModel.loadForecast(showsLoading: false)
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
        .refreshable { await refresh() }
    }
}
