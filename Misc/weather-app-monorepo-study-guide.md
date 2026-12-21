# SwiftUI Weather App: Monorepo Study Guide

Build one fixed-city weather screen to practice how local Swift packages work together.

| Step | Study | Build and verify |
|---|---|---|
| 1. Wire local packages | SwiftPM manifests, products, targets, dependencies, and `public` access | Link your app to a local package product, import its module, and build. Your Xcode project already links all four products; the build wasn’t verified in this session. |
| 2. Use `DSCuacaKit` | How SwiftUI components cross module boundaries | Declare `DSCuacaKit` as a dependency in `Features/WeatherHome/Package.swift`. Export one public SwiftUI panel from the design kit and render it in `WeatherHome`. Linking both products to the app does not declare this package-to-package dependency. |
| 3. Build `WeatherHome` offline | SwiftUI state, `async/await`, and initializer injection | Define a `WeatherClient` contract and a fixed-city screen. Use a stub to preview loading, success, and error states without an API. |
| 4. Wire `App` and `Flow` | The composition root and screen factories | The app creates the stub and passes `makeWeatherHome` to `Flow`. Confirm that `Flow` can show the screen without knowing about the client. |
| 5. Add live `Networking` | `URLSession`, HTTP status handling, and response decoding | Add a thin HTTP client in `Networking`. Keep the weather endpoints (`APIEndpoints`) and response mapping inside `WeatherHome`. Swap the stub for the live use case at the root without changing `Flow`. |
| 6. Add the location to `WeatherHome` | Sharing state between features through a `Foundation` contract | Add a `LocationStore` package in `Foundation` (a protocol plus a `UserDefaults` implementation, no UI). `WeatherHome` reads the location from it and falls back to `Petaling Jaya`. The app creates one store at the composition root and passes it in. Verify that the forecast loads for the saved location, and that a fake store works in tests. |

There is no forecast detail screen, so there is no routing step. The home screen is the end of the flow.

**Next milestone:** Launch the app and see the live 5-day forecast on the `WeatherHome` screen for the stored location, using `DSCuacaKit` components.

## Next phase: Settings

A separate `Settings` package in `Features` lets the user change the location. It takes the same `LocationStore` and writes to it. `Settings` and `WeatherHome` never import each other, and `Flow` only routes between them. `WeatherHome` should reload when the user returns from Settings.

## Next phase: Debug panel

A debug-only panel (`#if DEBUG`) to test every edge case without changing code or relying on the real network, location or API.

- **Where:** a `Debug` feature package, opened from the composition root in debug builds only. It never ships in release.
- **How:** the app already injects `APIClient` and `DeviceLocationProviding` at the composition root, so the panel swaps in fakes there.
- **Location cases:** granted with a chosen place, denied, unavailable, and a place name that does not match the API (for example `George Town` vs `Georgetown`).
- **Network cases:** offline, slow response, timeout, HTTP 4xx and 5xx, malformed JSON, and an empty list.
- **Screen states to force:** loading, loaded, empty, failed, and location off.
- **Goal:** open the panel, pick a case, and see exactly how Home behaves, including pull to refresh and Try again.
