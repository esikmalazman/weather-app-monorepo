import Foundation

/// Sends a request. `URLSession` is the real one; tests can pass a fake.
public protocol HTTPTransport: Sendable {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: HTTPTransport {}

/// Talks to one HTTPS host. It fetches an endpoint, checks the status and returns the decoded response.
public struct APIClient: Sendable {
    public static let dataGovMY = APIClient(host: "api.data.gov.my")

    public let host: String
    private let transport: any HTTPTransport
    private let decoder: JSONDecoder

    public init(
        host: String,
        transport: any HTTPTransport = URLSession.shared,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.host = host
        self.transport = transport
        self.decoder = decoder
    }

    /// Builds the full HTTPS URL for an endpoint, e.g. path `weather/forecast`.
    public func url(for endpoint: some Endpoint) -> URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = endpoint.path.hasPrefix("/") ? endpoint.path : "/" + endpoint.path
        components.queryItems = endpoint.queryItems.isEmpty ? nil : endpoint.queryItems
        return components.url
    }

    /// Sends a GET request and returns the response decoded as `Response`. Non-2xx responses throw `APIError.httpStatus`.
    public func send<Response: Decodable & Sendable>(
        _ endpoint: some Endpoint,
        as: Response.Type
    ) async throws -> Response {
        guard let url = url(for: endpoint) else { throw APIError.invalidURL }

        let (data, response) = try await transport.data(for: URLRequest(url: url))

        guard let http = response as? HTTPURLResponse else { throw APIError.invalidResponse }
        guard (200..<300).contains(http.statusCode) else { throw APIError.httpStatus(http.statusCode) }

        do {
            return try decoder.decode(Response.self, from: data)
        } catch {
            throw APIError.decoding(error)
        }
    }
}
