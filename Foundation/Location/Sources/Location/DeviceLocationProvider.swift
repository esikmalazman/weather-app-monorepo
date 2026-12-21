import CoreLocation
import MapKit

/// What the device location lookup found.
public enum DeviceLocationResult: Sendable, Equatable {
    case place(String)
    case denied
    case unavailable
}

/// Gives the place name of where the device is now.
public protocol DeviceLocationProviding: Sendable {
    /// Asks for location permission if needed.
    func currentLocation() async -> DeviceLocationResult
}

public struct DeviceLocationProvider: DeviceLocationProviding {
    public init() {}

    public func currentLocation() async -> DeviceLocationResult {
        let session = CLServiceSession(authorization: .whenInUse)
        defer { session.invalidate() }

        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                if let location = update.location {
                    guard let name = await placeName(for: location) else { return .unavailable }
                    return .place(name)
                }
                if update.authorizationDenied || update.authorizationDeniedGlobally || update.authorizationRestricted {
                    return .denied
                }
                if update.locationUnavailable {
                    return .unavailable
                }
            }
        } catch {
            return .unavailable
        }
        return .unavailable
    }

    private func placeName(for location: CLLocation) async -> String? {
        guard let request = MKReverseGeocodingRequest(location: location) else { return nil }
        // request Mapkit to return location in Malay to follow weather API rules
        request.preferredLocale = Locale(identifier: "ms_MY")
        let mapItems = try? await request.mapItems
        return mapItems?.first?.addressRepresentations?.cityName
    }
}
