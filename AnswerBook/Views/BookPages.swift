import SwiftUI

struct BookBinding<Content: View>: View {
    let isOpen: Bool
    @ViewBuilder var content: Content

    var body: some View {
        content
            .clipShape(.rect(cornerRadius: 9))
            .overlay(alignment: .leading) {
                LinearGradient(colors: [.black.opacity(0.22), .white.opacity(0.08), .clear],
                               startPoint: .leading, endPoint: .trailing)
                    .frame(width: 13)
                    .clipShape(.rect(cornerRadius: 8))
                    .allowsHitTesting(false)
            }
            .padding(.trailing, 9)
            .padding(.bottom, 10)
            .background(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 9)
                    .fill(LinearGradient(colors: [BookStyle.paper, BookStyle.agedGold, BookStyle.paper, BookStyle.paperSecondary],
                                         startPoint: .top, endPoint: .bottom))
                    .padding(.leading, 8)
                    .padding(.bottom, 3)
                    .padding(.trailing, 3)
            }
            .background(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.126, green: 0.213, blue: 0.163))
            }
            .overlay(alignment: .trailing) {
                Canvas { context, size in
                    for offset in [1.0, 3.0, 5.0] {
                        let x = size.width - offset
                        context.stroke(Path { path in
                            path.move(to: .init(x: x, y: 10))
                            path.addLine(to: .init(x: x, y: size.height - 9))
                        }, with: .color(BookStyle.paperSecondary.opacity(0.32)), lineWidth: 0.5)
                    }
                }
                .frame(width: 6)
                .padding(.trailing, 2)
                .allowsHitTesting(false)
            }
            .shadow(color: .black.opacity(isOpen ? 0.27 : 0.44), radius: 17, x: 1, y: 13)
    }
}

struct BookCover: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.168, green: 0.288, blue: 0.213),
                    Color(red: 0.082, green: 0.163, blue: 0.116),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            CoverArt()
                .padding(.leading, 12)
            BookRibbon()
                .fill(Color(red: 0.53, green: 0.23, blue: 0.22))
                .frame(width: 19, height: 46)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .padding(.trailing, 35)
                .shadow(color: .black.opacity(0.32), radius: 3, x: 1, y: 3)
        }
        .aspectRatio(0.84, contentMode: .fit)
    }
}

private struct BookRibbon: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: .zero)
            path.addLine(to: .init(x: rect.maxX, y: 0))
            path.addLine(to: .init(x: rect.maxX, y: rect.maxY))
            path.addLine(to: .init(x: rect.midX, y: rect.maxY - 8))
            path.addLine(to: .init(x: 0, y: rect.maxY))
            path.closeSubpath()
        }
    }
}

struct AnswerPage: View {
    let answer: Answer

    var body: some View {
        VStack(spacing: 18) {
            HStack {
                Rectangle().frame(height: 1).foregroundStyle(BookStyle.agedGold.opacity(0.30))
                Text("第 \(answer.pageNumber) 頁")
                    .font(.caption.monospacedDigit().weight(.semibold))
                    .fixedSize()
                Rectangle().frame(height: 1).foregroundStyle(BookStyle.agedGold.opacity(0.30))
            }
            .foregroundStyle(BookStyle.paperSecondary)

            ZStack {
                Circle().strokeBorder(BookStyle.agedGold.opacity(0.38), lineWidth: 1)
                    .frame(width: 96, height: 96)
                Circle().strokeBorder(BookStyle.agedGold.opacity(0.36), style: StrokeStyle(lineWidth: 1, dash: [1, 4]))
                    .frame(width: 84, height: 84)
                Image(systemName: answer.motif.symbol)
                    .font(.system(size: 34, weight: .light))
                    .foregroundStyle(BookStyle.ink)
            }
            .accessibilityHidden(true)

            Text(answer.title)
                .font(BookStyle.serif(.largeTitle, weight: .semibold))
                .lineSpacing(5)
                .foregroundStyle(BookStyle.ink)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("book.answer")
            Text(answer.prompt)
                .font(.body)
                .lineSpacing(6)
                .foregroundStyle(BookStyle.paperSecondary)
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
        .padding(.horizontal, 27)
        .padding(.vertical, 33)
        .frame(maxWidth: .infinity, minHeight: 407)
        .background {
            LinearGradient(colors: [BookStyle.paper, Color(red: 0.899, green: 0.849, blue: 0.716)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 5)
                .strokeBorder(BookStyle.agedGold.opacity(0.36))
                .padding(12)
                .allowsHitTesting(false)
        }
    }
}
