import SwiftUI

enum BookStyle {
    static let background = Color(red: 0.081, green: 0.090, blue: 0.076)
    static let light = Color(red: 0.956, green: 0.923, blue: 0.838)
    static let muted = Color(red: 0.743, green: 0.728, blue: 0.657)
    static let gold = Color(red: 0.824, green: 0.710, blue: 0.453)
    static let agedGold = Color(red: 0.540, green: 0.466, blue: 0.282)
    static let paper = Color(red: 0.947, green: 0.910, blue: 0.804)
    static let ink = Color(red: 0.133, green: 0.193, blue: 0.150)
    static let paperSecondary = Color(red: 0.345, green: 0.319, blue: 0.239)

    static func serif(_ textStyle: Font.TextStyle, weight: Font.Weight = .regular) -> Font {
        .system(textStyle, design: .serif).weight(weight)
    }
}

struct FlipEffect: ViewModifier {
    var angle: Double
    var opacity: Double

    func body(content: Content) -> some View {
        content
            .rotation3DEffect(.degrees(angle), axis: (x: 0, y: 1, z: 0), anchor: .leading, perspective: 0.25)
            .opacity(opacity)
    }
}
