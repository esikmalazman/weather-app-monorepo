import Foundation

/// Describes one API call: where to call and what type comes back.
/// Each feature defines its own enum that conforms to this, one case per call.
public protocol Endpoint: Sendable {
    /// The type the JSON response is decoded into.
    associatedtype Response: Decodable & Sendable

    /// Where to call, e.g. `weather/forecast`.
    var path: String { get }

    /// URL parameters, e.g. `?limit=5`. Empty by default.
    var queryItems: [URLQueryItem] { get }
}

public extension Endpoint {
    var queryItems: [URLQueryItem] { [] }
}
