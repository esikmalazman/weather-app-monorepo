/// One daily record as returned by the weather API.
struct WeatherForecastDTO: Decodable, Sendable {
    struct Location: Decodable, Sendable {
        let id: String
        let name: String

        enum CodingKeys: String, CodingKey {
            case id = "location_id"
            case name = "location_name"
        }
    }

    let location: Location
    let date: String
    let summary: String
    let minimumCelsius: Int
    let maximumCelsius: Int

    enum CodingKeys: String, CodingKey {
        case location
        case date
        case summary = "summary_forecast"
        case minimumCelsius = "min_temp"
        case maximumCelsius = "max_temp"
    }
}
