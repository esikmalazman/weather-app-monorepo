import Foundation

/// Describes one API call: where to call and with which parameters.
/// Each feature defines its own enum that conforms to this, one case per call.
public protocol Endpoint: Sendable {
    /// Where to call, e.g. `weather/forecast`.
    var path: String { get }

    /// URL parameters, e.g. `?limit=5`. Empty by default.
    var queryItems: [URLQueryItem] { get }
}

public extension Endpoint {
    var queryItems: [URLQueryItem] { [] }
}
