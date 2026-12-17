/// Loads a forecast for the location selected by the user.
public protocol GetWeatherForecastUseCase: Sendable {
    func getWeatherForecast(locationID: String) async throws -> WeatherForecast
}
