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

    private let locationID: String
    private let useCase: any GetWeatherForecastUseCase

    init(locationID: String, useCase: any GetWeatherForecastUseCase) {
        self.locationID = locationID
        self.useCase = useCase
    }

    func loadForecast() async {
        state = .loading

        do {
            let forecast = try await useCase.getWeatherForecast(locationID: locationID)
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
