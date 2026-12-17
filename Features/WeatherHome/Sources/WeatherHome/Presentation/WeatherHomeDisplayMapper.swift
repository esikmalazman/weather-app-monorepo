import Foundation


enum WeatherHomeDisplayMapper {
    static func makeDisplayContent(from forecast: WeatherForecast) -> WeatherHomeDisplayContent? {
        guard let firstDay = forecast.days.first else { return nil }

        let heroDate = firstDay.date.formatted(Date.FormatStyle(timeZone: .gmt).weekday(.wide).day().month(.wide))
        let hero = WeatherHomeDisplayContent.Hero(
            location: forecast.locationName,
            date: "Forecast for \(heroDate)",
            temperature: "\(temperatureRange(for: firstDay))C",
            condition: firstDay.summary,
            symbolName: weatherSymbol(for: firstDay.summary)
        )
        let rows = forecast.days.map { day in
            WeatherHomeDisplayContent.Row(
                id: day.date,
                day: day.date.formatted(Date.FormatStyle(timeZone: .gmt).weekday(.abbreviated)),
                condition: day.summary,
                symbolName: weatherSymbol(for: day.summary),
                temperatureRange: temperatureRange(for: day)
            )
        }

        return WeatherHomeDisplayContent(hero: hero, rows: rows)
    }

    private static func temperatureRange(for day: WeatherForecast.Day) -> String {
        "\(day.minimumCelsius)° / \(day.maximumCelsius)°"
    }

    private static func weatherSymbol(for summary: String) -> String {
        switch summary {
        case "Ribut petir": "cloud.bolt.rain"
        case "Hujan": "cloud.rain"
        case "Tiada Hujan": "cloud.sun"
        default: "cloud"
        }
    }
}


struct WeatherHomeDisplayContent {
    struct Hero {
        let location: String
        let date: String
        let temperature: String
        let condition: String
        let symbolName: String
    }

    struct Row: Identifiable {
        let id: Date
        let day: String
        let condition: String
        let symbolName: String
        let temperatureRange: String
    }

    let hero: Hero
    let rows: [Row]
}
