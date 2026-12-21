import Location
import Observation

@MainActor
@Observable
final class WeatherHomeViewModel {
    enum State {
        case loading
        case loaded(WeatherHomeDisplayContent)
        case empty
        case failed
        case locationDenied
    }

    private(set) var state: State = .loading
    private let locationProvider: any DeviceLocationProviding
    private let useCase: any WeatherForecastUseCase

    init(
        locationProvider: any DeviceLocationProviding,
        useCase: any WeatherForecastUseCase
    ) {
        self.locationProvider = locationProvider
        self.useCase = useCase
    }

    /// A pull to refresh passes `showsLoading: false`, so the current content stays visible meanwhile.
    func loadForecast(showsLoading: Bool = true) async {
        if showsLoading { state = .loading }

        let location = await locationProvider.currentLocation()
        guard !Task.isCancelled else { return }

        let locationName: String
        switch location {
        case .place(let name):
            locationName = name
        case .denied:
            state = .locationDenied
            return
        case .unavailable:
            state = .failed
            return
        }

        do {
            let forecast = try await useCase.getWeatherForecast(locationName: locationName)
            guard !Task.isCancelled else { return }
            if let content = WeatherHomeDisplayMapper.makeDisplayContent(from: forecast) {
                state = .loaded(content)
            } else {
                state = .empty
            }
        } catch {
            guard !Task.isCancelled else { return }
            state = .failed
        }
    }
}
