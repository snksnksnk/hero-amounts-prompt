import SwiftUI

/// Vector recreation of the red circular "L / A" logo mark.
///
/// Geometry: a circle clips three parallel ~56° bands (left stroke, "A" chevron)
/// plus a horizontal base bar. All coordinates live in a 388.59 × 349.8 design space
/// and are scaled uniformly (aspect-ratio preserved, centred) into any rect,
/// so the mark stays crisp at every size.
struct LogoMark: Shape {
    static let designSize = CGSize(width: 388.59, height: 349.8)
    static let brandRed = Color(red: 234 / 255, green: 0 / 255, blue: 42 / 255)   // #EA002A

    func path(in rect: CGRect) -> Path {
        let s = min(rect.width / Self.designSize.width, rect.height / Self.designSize.height)
        let ox = rect.midX - Self.designSize.width * s / 2
        let oy = rect.midY - Self.designSize.height * s / 2
        func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: ox + x * s, y: oy + y * s) }

        let c = p(193.79, 194.8)   // clipping circle centre
        let r = 194.8 * s       // clipping circle radius

        var path = Path()

        // Left stroke
        path.move(to: p(216.43, 1.32))
        path.addLine(to: p(23.33, 289.1))
        path.addRelativeArc(center: c, radius: r, startAngle: .degrees(151.05), delta: .degrees(23.1))
        path.addLine(to: p(138.7, 7.95))
        path.addRelativeArc(center: c, radius: r, startAngle: .degrees(-106.43), delta: .degrees(23.1))
        path.closeSubpath()

        // "A" chevron
        path.move(to: p(272.08, 16.94))
        path.addLine(to: p(388.54, 190.5))
        path.addRelativeArc(center: c, radius: r, startAngle: .degrees(-1.27), delta: .degrees(25.43))
        path.addLine(to: p(272.06, 126.31))
        path.addLine(to: p(200.6, 232.8))
        path.addLine(to: p(127.24, 232.8))
        path.closeSubpath()

        // Base bar
        path.move(to: p(23.17, 288.8))
        path.addLine(to: p(273.23, 288.8))
        path.addLine(to: p(314.16, 349.8))
        path.addLine(to: p(75.79, 349.8))
        path.addRelativeArc(center: c, radius: r, startAngle: .degrees(127.28), delta: .degrees(23.87))
        path.closeSubpath()
        return path
    }
}

/// Drop-in view: `LogoView().frame(width: 120, height: 120)`
struct LogoView: View {
    var color: Color = LogoMark.brandRed

    var body: some View {
        LogoMark()
            .fill(color)
            .aspectRatio(LogoMark.designSize, contentMode: .fit)
    }
}

#Preview {
    VStack(spacing: 32) {
        LogoView().frame(width: 240, height: 240)
        HStack(spacing: 24) {
            LogoView().frame(width: 64, height: 64)
            LogoView().frame(width: 32, height: 32)
            LogoView(color: .primary).frame(width: 32, height: 32)
        }
    }
    .padding()
}
