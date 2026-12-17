import Foundation

/// The selected location and its daily forecast in chronological order.
public struct WeatherForecast: Sendable {
    public struct Day: Sendable {
        /// A forecast calendar date represented as midnight UTC, not an observation time.
        public let date: Date
        public let summary: String
        public let minimumCelsius: Int
        public let maximumCelsius: Int

        public init(date: Date, summary: String, minimumCelsius: Int, maximumCelsius: Int) {
            self.date = date
            self.summary = summary
            self.minimumCelsius = minimumCelsius
            self.maximumCelsius = maximumCelsius
        }
    }

    public let locationName: String
    public let days: [Day]

    public init(locationName: String, days: [Day]) {
        self.locationName = locationName
        self.days = days
    }
}
