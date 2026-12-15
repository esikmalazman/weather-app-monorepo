import CoreText
import Foundation
import OSLog
import SwiftUI

/// Allo typography on the Cuaca type scale.
public enum Typography {
    /// Base sizes in points before Dynamic Type scaling.
    public enum Size: Int, Sendable {
        case xxs12 = 12
        case xs16 = 16
        case s21 = 21
        case m27 = 27
        case l35 = 35
        case xl46 = 46
        case xxl60 = 60
    }

    /// The Allo weights supported by the design system.
    public enum Weight: String, Sendable {
        case regular = "AlloVariable-Regular"
        case semibold = "AlloVariable-SemiBold"
        case bold = "AlloVariable-Bold"

        fileprivate var systemWeight: Font.Weight {
            switch self {
            case .regular: return .regular
            case .semibold: return .semibold
            case .bold: return .bold
            }
        }
    }

    private static let logger = Logger(subsystem: "DSCuacaKit", category: "Typography")

    private static let isFontRegistered: Bool = {
        guard let url = Bundle.module.url(forResource: "AlloVariable", withExtension: "ttf") else {
            logger.fault("AlloVariable.ttf is missing from the DSCuacaKit resource bundle.")
            return false
        }

        var registrationError: Unmanaged<CFError>?
        if CTFontManagerRegisterFontsForURL(url as CFURL, .process, &registrationError) {
            return true
        }

        if let error = registrationError?.takeRetainedValue(),
           CFErrorGetCode(error) == CTFontManagerError.alreadyRegistered.rawValue {
            return true
        }

        logger.fault("AlloVariable.ttf could not be registered. Using system typography.")
        return false
    }()

    /// Creates an Allo font that scales with the given SwiftUI text style.
    public static func font(_ size: Size, weight: Weight, relativeTo textStyle: Font.TextStyle) -> Font {
        guard isFontRegistered else {
            return .system(textStyle).weight(weight.systemWeight)
        }

        return .custom(weight.rawValue, size: CGFloat(size.rawValue), relativeTo: textStyle)
    }
}
