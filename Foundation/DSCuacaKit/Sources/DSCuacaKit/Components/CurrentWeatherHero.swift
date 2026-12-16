import SwiftUI

/// Displays a selected location's current weather on the Cuaca brand gradient.
public struct CurrentWeatherHero: View {
    @ScaledMetric(relativeTo: .largeTitle) private var symbolSize = Spacing.space32 * 2

    private let location: String
    private let date: String
    private let temperature: String
    private let condition: String
    private let symbolName: String

    /// Creates a hero with localized display strings and an SF Symbol for the condition.
    public init(location: String, date: String, temperature: String, condition: String, symbolName: String) {
        self.location = location
        self.date = date
        self.temperature = temperature
        self.condition = condition
        self.symbolName = symbolName
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.space16) {
            VStack(alignment: .leading, spacing: Spacing.space4) {
                Text(location)
                    .font(Typography.font(.m27, weight: .bold, relativeTo: .title))
                    .accessibilityAddTraits(.isHeader)
                Text(date)
                    .font(Typography.font(.xs16, weight: .regular, relativeTo: .body))
                    .foregroundStyle(Colors.textOnEmphasis.opacity(0.85))
            }

            ViewThatFits(in: .horizontal) {
                HStack(spacing: Spacing.space16) {
                    temperatureLabel.fixedSize()
                    Spacer(minLength: 0)
                    weatherSymbol
                }

                VStack(alignment: .leading, spacing: Spacing.space8) {
                    temperatureLabel
                    weatherSymbol
                }
            }

            Text(condition)
                .font(Typography.font(.s21, weight: .semibold, relativeTo: .title3))
        }
        .foregroundStyle(Colors.textOnEmphasis)
        .padding(.horizontal, Spacing.space24)
        .padding(.vertical, Spacing.space32)
        .frame(maxWidth: .infinity, minHeight: 376, alignment: .leading)
        .background(Colors.backgroundEmphasisFade)
    }

    private var temperatureLabel: some View {
        Text(temperature)
            .font(Typography.font(.xxl60, weight: .bold, relativeTo: .largeTitle))
    }

    private var weatherSymbol: some View {
        Image(systemName: symbolName)
            .font(.system(size: symbolSize, weight: .regular))
            .accessibilityHidden(true)
    }
}

#Preview {
    CurrentWeatherHero(
        location: "Hagen, Germany",
        date: "Sunday, 23 April",
        temperature: "17°",
        condition: "Mostly sunny",
        symbolName: "sun.max"
    )
}
