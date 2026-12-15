import SwiftUI

/// Semantic colors for Cuaca.
public enum Colors {
    public static let textPrimary = Color.primary
    public static let textSecondary = Color.secondary

    public static let statusSuccess = Color("success", bundle: .module)
    public static let statusInfo = Color("info", bundle: .module)
    public static let statusWarning = Color("warning", bundle: .module)
    public static let statusFailure = Color("fail", bundle: .module)

    /// A green gradient for backgrounds that need emphasis.
    public static let backgroundEmphasis = LinearGradient(
        colors: [
            Color("jade", bundle: .module),
            Color("lime", bundle: .module),
            Color("pale", bundle: .module),
        ],
        startPoint: .top,
        endPoint: .bottom
    )
}
