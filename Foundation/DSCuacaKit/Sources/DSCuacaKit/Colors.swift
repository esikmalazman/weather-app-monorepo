import SwiftUI

/// Semantic colors for Cuaca.
public enum Colors {
    public static let textPrimary = Color.primary
    public static let textSecondary = Color.secondary

    public static let statusSuccess = Color("success", bundle: .module)
    public static let statusInfo = Color("info", bundle: .module)
    public static let statusWarning = Color("warning", bundle: .module)
    public static let statusFailure = Color("fail", bundle: .module)

    private static let jade = Color("jade", bundle: .module)
    private static let lime = Color("lime", bundle: .module)
    private static let pale = Color("pale", bundle: .module)

    /// A green gradient for backgrounds that need emphasis.
    public static let backgroundEmphasis = LinearGradient(
        colors: [jade, lime, pale],
        startPoint: .top,
        endPoint: .bottom
    )

    static let textOnEmphasis = Color(red: 17.0 / 255, green: 45.0 / 255, blue: 32.0 / 255)

    static let backgroundEmphasisFade = LinearGradient(
        stops: [
            Gradient.Stop(color: jade, location: 0),
            Gradient.Stop(color: lime, location: 0.48),
            Gradient.Stop(color: pale, location: 0.77),
            Gradient.Stop(color: .white, location: 1),
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}
