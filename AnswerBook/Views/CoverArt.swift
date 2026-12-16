import SwiftUI

struct CoverArt: View {
    var body: some View {
        Canvas { context, size in
            var design = context
            design.scaleBy(x: size.width / 340, y: size.height / 410)
            drawFrame(in: design)
            drawLandscape(in: design)
            drawSky(in: design)
        }
        .accessibilityHidden(true)
    }

    private func drawFrame(in context: GraphicsContext) {
        let outer = CGRect(x: 17, y: 16, width: 306, height: 378)
        let inner = outer.insetBy(dx: 7, dy: 7)
        context.stroke(Path(roundedRect: outer, cornerRadius: 7), with: .color(BookStyle.gold.opacity(0.8)), lineWidth: 1)
        context.stroke(Path(roundedRect: inner, cornerRadius: 4), with: .color(BookStyle.gold.opacity(0.43)), lineWidth: 0.65)

        let arch = Path { path in
            path.move(to: CGPoint(x: 57, y: 340))
            path.addLine(to: CGPoint(x: 57, y: 183))
            path.addQuadCurve(to: CGPoint(x: 170, y: 51), control: CGPoint(x: 57, y: 86))
            path.addQuadCurve(to: CGPoint(x: 283, y: 183), control: CGPoint(x: 283, y: 86))
            path.addLine(to: CGPoint(x: 283, y: 340))
            path.closeSubpath()
        }
        context.fill(arch, with: .linearGradient(
            Gradient(colors: [Color(red: 0.071, green: 0.143, blue: 0.111), Color(red: 0.202, green: 0.289, blue: 0.190)]),
            startPoint: CGPoint(x: 170, y: 65), endPoint: CGPoint(x: 170, y: 340)
        ))
        context.stroke(arch, with: .color(BookStyle.gold.opacity(0.78)), lineWidth: 1)
        for point in [CGPoint(x: 33, y: 32), CGPoint(x: 307, y: 32),
                      CGPoint(x: 33, y: 378), CGPoint(x: 307, y: 378)] {
            context.stroke(diamond(at: point, radius: 4), with: .color(BookStyle.gold), lineWidth: 0.8)
        }
        let base = Path { path in
            path.move(to: CGPoint(x: 117, y: 365))
            path.addLine(to: CGPoint(x: 157, y: 365))
            path.move(to: CGPoint(x: 183, y: 365))
            path.addLine(to: CGPoint(x: 223, y: 365))
        }
        context.stroke(base, with: .color(BookStyle.gold.opacity(0.6)), lineWidth: 0.7)
        context.fill(diamond(at: CGPoint(x: 170, y: 365), radius: 4), with: .color(BookStyle.gold))
    }

    private func drawLandscape(in context: GraphicsContext) {
        let mountains: [[CGPoint]] = [
            [.init(x: 58, y: 279), .init(x: 105, y: 231), .init(x: 130, y: 251), .init(x: 177, y: 203),
             .init(x: 209, y: 236), .init(x: 226, y: 222), .init(x: 282, y: 275)],
            [.init(x: 58, y: 304), .init(x: 98, y: 271), .init(x: 123, y: 286), .init(x: 151, y: 263),
             .init(x: 193, y: 286), .init(x: 232, y: 253), .init(x: 282, y: 300)],
        ]
        for (index, points) in mountains.enumerated() {
            let ridge = Path { path in
                path.addLines(points)
                path.addLine(to: CGPoint(x: 282, y: 339))
                path.addLine(to: CGPoint(x: 58, y: 339))
                path.closeSubpath()
            }
            context.fill(ridge, with: .color(
                index == 0 ? Color(red: 0.162, green: 0.247, blue: 0.175) : Color(red: 0.103, green: 0.183, blue: 0.132)
            ))
            context.stroke(Path { $0.addLines(points) }, with: .color(BookStyle.gold.opacity(0.65)), lineWidth: 0.9)
        }
        for index in 0..<5 {
            let y = 303.0 + Double(index) * 7
            let span = [30.0, 39, 25, 46, 20][index]
            let center = [176.0, 165, 182, 163, 174][index]
            let water = Path { path in
                path.move(to: CGPoint(x: center - span / 2, y: y))
                path.addLine(to: CGPoint(x: center + span / 2, y: y))
            }
            context.stroke(water, with: .color(BookStyle.gold.opacity(0.46)), lineWidth: 0.65)
        }
    }

    private func drawSky(in context: GraphicsContext) {
        let center = CGPoint(x: 170, y: 154)
        context.fill(
            Path(ellipseIn: CGRect(x: 88, y: 72, width: 164, height: 164)),
            with: .radialGradient(
                Gradient(colors: [BookStyle.gold.opacity(0.21), .clear]),
                center: center, startRadius: 3, endRadius: 82
            )
        )

        for radius in [58.0, 49] {
            context.stroke(Path(ellipseIn: CGRect(x: center.x - radius, y: center.y - radius,
                                                  width: 2 * radius, height: 2 * radius)),
                           with: .color(BookStyle.gold.opacity(radius == 58 ? 0.38 : 0.66)),
                           style: StrokeStyle(lineWidth: 0.65, dash: radius == 58 ? [1, 3.4] : []))
        }
        for index in 0..<24 {
            let angle = Double(index) * .pi / 12
            let outside = index.isMultiple(of: 6) ? 43.0 : 39.0
            let ray = Path { path in
                path.move(to: CGPoint(x: center.x + cos(angle) * 32, y: center.y + sin(angle) * 32))
                path.addLine(to: CGPoint(x: center.x + cos(angle) * outside, y: center.y + sin(angle) * outside))
            }
            context.stroke(ray, with: .color(BookStyle.gold), style: StrokeStyle(lineWidth: 0.85, lineCap: .round))
        }
        let disc = CGRect(x: 143, y: 127, width: 54, height: 54)
        context.fill(Path(ellipseIn: disc), with: .linearGradient(
            Gradient(colors: [BookStyle.light, BookStyle.gold, BookStyle.agedGold]),
            startPoint: CGPoint(x: 145, y: 126), endPoint: CGPoint(x: 189, y: 179)
        ))
        context.stroke(Path(ellipseIn: disc.insetBy(dx: 4, dy: 4)), with: .color(BookStyle.ink.opacity(0.38)), lineWidth: 0.6)

        for (x, y, radius) in [(100.0, 160.0, 4.0), (242, 157, 5), (109, 197, 2.5), (232, 113, 3),
                                (131, 100, 2), (205, 87, 2), (250, 196, 2.5), (84, 211, 2)] {
            context.fill(diamond(at: CGPoint(x: x, y: y), radius: radius), with: .color(BookStyle.gold.opacity(0.78)))
        }
    }

    private func diamond(at center: CGPoint, radius: CGFloat) -> Path {
        Path { path in
            path.move(to: CGPoint(x: center.x, y: center.y - radius))
            path.addLine(to: CGPoint(x: center.x + radius * 0.66, y: center.y))
            path.addLine(to: CGPoint(x: center.x, y: center.y + radius))
            path.addLine(to: CGPoint(x: center.x - radius * 0.66, y: center.y))
            path.closeSubpath()
        }
    }
}
