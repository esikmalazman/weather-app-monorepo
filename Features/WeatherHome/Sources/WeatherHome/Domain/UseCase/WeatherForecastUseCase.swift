import Foundation
import Networking

/// Loads a forecast for the location name entered by the user.
public protocol WeatherForecastUseCase: Sendable {
    func getWeatherForecast(locationName: String) async throws -> WeatherForecast
}

/// Loads the forecast from the weather API: today plus the next 4 days, oldest first.
public struct WeatherForecastImplementor: WeatherForecastUseCase {
    private enum UseCaseError: Error {
        case invalidDate
    }

    private static let daysAfterStart = 4
    private let client: APIClient
    private let now: @Sendable () -> Date

    public init(
        client: APIClient,
        now: @escaping @Sendable () -> Date = { Date() }
    ) {
        self.client = client
        self.now = now
    }

    public func getWeatherForecast(locationName: String) async throws -> WeatherForecast {
        let (startDate, endDate) = try dateRange()
        let matches = try await client.send(
            APIEndpoints.forecast(locationName: locationName, startDate: startDate, endDate: endDate),
            as: [WeatherForecastDTO].self
        )

        // A name can match several places (e.g. a district and a town), so keep only the first one.
        let records = matches.filter { $0.location.id == matches.first?.location.id }

        let dateFormat = Date.ISO8601FormatStyle().year().month().day().dateSeparator(.dash)
        let days = try records
            .map { record in
                WeatherForecast.Day(
                    date: try dateFormat.parse(record.date),
                    summary: record.summary,
                    minimumCelsius: record.minimumCelsius,
                    maximumCelsius: record.maximumCelsius
                )
            }
            .sorted { $0.date < $1.date }

        return WeatherForecast(locationName: records.first?.location.name ?? "", days: days)
    }

    /// The device's current calendar day and the day 4 days later, as midnight UTC dates.
    private func dateRange() throws -> (start: Date, end: Date) {
        var utcCalendar = Calendar(identifier: .gregorian)
        utcCalendar.timeZone = .gmt

        let today = Calendar.current.dateComponents([.year, .month, .day], from: now())
        guard
            let start = utcCalendar.date(from: today),
            let end = utcCalendar.date(byAdding: .day, value: Self.daysAfterStart, to: start)
        else { throw UseCaseError.invalidDate }

        return (start, end)
    }
}
