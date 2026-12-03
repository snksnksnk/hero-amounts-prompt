import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// "Singularity Type" by Davide Mascioli (commercial, from MyFonts).
///
/// Setup:
/// 1. Buy/download the font and drag the .otf/.ttf files into the Xcode project
///    (tick your app target).
/// 2. Info.plist → "Fonts provided by application" (UIAppFonts) → add each file name,
///    e.g. `SingularityType-Bold.otf`.
/// 3. If the text still renders in the fallback font, print the real PostScript
///    names with `SingularityFont.logInstalledNames()` and add them to `candidates`.
enum SingularityFont {
    enum Weight { case extraLight, light, regular, bold }

    /// Likely PostScript names per weight (first one that is installed wins).
    static func candidates(_ weight: Weight) -> [String] {
        switch weight {
        case .extraLight: return ["SingularityType-ExtraLight", "SingularityTypeExtraLight", "Singularity Type ExtraLight"]
        case .light:      return ["SingularityType-Light", "SingularityTypeLight", "Singularity Type Light"]
        case .regular:    return ["SingularityType-Regular", "SingularityType", "Singularity Type Regular"]
        case .bold:       return ["SingularityType-Bold", "SingularityTypeBold", "Singularity Type Bold"]
        }
    }

    static func font(_ weight: Weight = .bold, size: CGFloat, relativeTo style: Font.TextStyle = .title) -> Font {
        if let name = candidates(weight).first(where: isInstalled) {
            return .custom(name, size: size, relativeTo: style)
        }
        // Fallback until the font is bundled: a geometric-looking system face.
        let fallback: Font.Weight = weight == .bold ? .bold : weight == .regular ? .regular : .light
        return .system(size: size, weight: fallback, design: .default)
    }

    private static func isInstalled(_ name: String) -> Bool {
        #if canImport(UIKit)
        return UIFont(name: name, size: 12) != nil
        #elseif canImport(AppKit)
        return NSFont(name: name, size: 12) != nil
        #else
        return false
        #endif
    }

    /// Debug helper: prints every installed font name containing "Singular".
    static func logInstalledNames() {
        #if canImport(UIKit)
        for family in UIFont.familyNames where family.localizedCaseInsensitiveContains("singular") {
            print(family, UIFont.fontNames(forFamilyName: family))
        }
        #elseif canImport(AppKit)
        print(NSFontManager.shared.availableFonts.filter { $0.localizedCaseInsensitiveContains("singular") })
        #endif
    }
}

/// The wordmark text set in Singularity Type.
struct WordmarkText: View {
    var text = "EUROBANK"
    var size: CGFloat = 32
    var weight: SingularityFont.Weight = .bold
    var color: Color = .primary

    var body: some View {
        Text(text)
            .font(SingularityFont.font(weight, size: size))
            .foregroundStyle(color)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
    }
}

/// Logo mark + wordmark side by side; scales with `height`.
struct LogoLockup: View {
    var height: CGFloat = 40

    var body: some View {
        HStack(spacing: height * 0.3) {
            LogoView().frame(height: height)
            WordmarkText(size: height * 0.6)
        }
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 24) {
        Text("EUROBANK")
            .font(SingularityFont.font(.bold, size: 40))
        WordmarkText(size: 28, weight: .regular)
        LogoLockup(height: 48)
    }
    .padding()
}
