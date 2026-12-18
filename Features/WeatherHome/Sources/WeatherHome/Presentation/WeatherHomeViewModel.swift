import Observation

@MainActor
@Observable
final class WeatherHomeViewModel {
    enum State {
        case loading
        case loaded(WeatherHomeDisplayContent)
        case empty
        case failed
    }

    private(set) var state: State = .loading

    private let locationName: String
    private let useCase: any WeatherForecastUseCase

    init(
        locationName: String,
        useCase: any WeatherForecastUseCase
    ) {
        self.locationName = locationName
        self.useCase = useCase
    }

    func loadForecast() async {
        state = .loading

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
