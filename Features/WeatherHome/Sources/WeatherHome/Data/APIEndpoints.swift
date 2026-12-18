import Foundation
import Networking

/// Every API call the weather home feature makes: its path and query items.
enum APIEndpoints: Endpoint {
    /// Daily forecast for locations matching a name (case-insensitive) between two dates (inclusive), oldest first.
    case forecast(locationName: String, startDate: Date, endDate: Date)

    var path: String {
        switch self {
        case .forecast: "weather/forecast"
        }
    }

    var queryItems: [URLQueryItem] {
        switch self {
        case .forecast(let locationName, let startDate, let endDate):
            [
                URLQueryItem(
                    name: "icontains",
                    value: "\(locationName.trimmingCharacters(in: .whitespacesAndNewlines))@location__location_name"
                ),
                URLQueryItem(name: "date_start", value: "\(Self.format(startDate))@date"),
                URLQueryItem(name: "date_end", value: "\(Self.format(endDate))@date"),
                URLQueryItem(name: "sort", value: "date"),
            ]
        }
    }

    private static func format(_ date: Date) -> String {
        date.formatted(Date.ISO8601FormatStyle().year().month().day().dateSeparator(.dash))
    }
}
