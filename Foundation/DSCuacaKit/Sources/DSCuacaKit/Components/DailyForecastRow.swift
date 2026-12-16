import SwiftUI

/// Displays one day's forecast using labels supplied by the feature.
@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
public struct DailyForecastRow: View {
    @ScaledMetric(relativeTo: .body) private var dayColumnWidth = Spacing.space32 * 3

    private let day: String
    private let condition: String
    private let symbolName: String
    private let temperatureRange: String

    /// Creates a row with localized labels, an SF Symbol name, and a formatted temperature range.
    public init(day: String, condition: String, symbolName: String, temperatureRange: String) {
        self.day = day
        self.condition = condition
        self.symbolName = symbolName
        self.temperatureRange = temperatureRange
    }

    public var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: Spacing.space8) {
                dayLabel
                    .fixedSize(horizontal: true, vertical: false)
                    .frame(minWidth: dayColumnWidth, alignment: .leading)
                conditionLabel
                    .fixedSize(horizontal: true, vertical: false)
                Spacer(minLength: Spacing.space8)
                rangeLabel
                    .fixedSize(horizontal: true, vertical: false)
            }

            VStack(alignment: .leading, spacing: Spacing.space4) {
                dayLabel
                conditionLabel
                rangeLabel
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, Spacing.space8)
        .accessibilityElement(children: .combine)
    }

    private var dayLabel: some View {
        Text(day)
            .font(Typography.font(.xs16, weight: .bold, relativeTo: .body))
            .foregroundStyle(Colors.textPrimary)
    }

    private var conditionLabel: some View {
        HStack(spacing: Spacing.space8) {
            Image(systemName: symbolName)
                .font(.caption)
                .accessibilityHidden(true)
            Text(condition)
                .font(Typography.font(.xxs12, weight: .regular, relativeTo: .caption))
        }
        .foregroundStyle(Colors.textSecondary)
    }

    private var rangeLabel: some View {
        Text(temperatureRange)
            .font(Typography.font(.xs16, weight: .bold, relativeTo: .body))
            .monospacedDigit()
            .foregroundStyle(Colors.textPrimary)
    }
}


#Preview {
    DailyForecastRow(
        day: "Mon",
        condition: "Hazy sun",
        symbolName: "sun.haze",
        temperatureRange: "18° / 26°"
    )
}
