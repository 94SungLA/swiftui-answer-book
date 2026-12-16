import SwiftUI

struct BookView: View {
    @AppStorage("answerbook.readings") private var savedReadings = Data()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AccessibilityFocusState private var answerFocused: Bool
    @State private var answer: Answer?
    @State private var showingHistory = false

    private var readings: [Reading] {
        (try? JSONDecoder().decode([Reading].self, from: savedReadings)) ?? []
    }

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 0) {
                    topBar
                    introduction
                        .padding(.top, 23)
                        .padding(.bottom, 28)
                    book
                    drawButton
                        .padding(.top, 25)
                }
                .padding(.horizontal, 25)
                .padding(.top, 4)
                .padding(.bottom, 24)
                .frame(maxWidth: 460)
                .frame(minHeight: geometry.size.height, alignment: .top)
                .frame(maxWidth: .infinity)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .background {
            RadialGradient(
                colors: [Color(red: 0.157, green: 0.191, blue: 0.143), BookStyle.background],
                center: .init(x: 0.49, y: 0.43),
                startRadius: 8,
                endRadius: 324
            )
            .ignoresSafeArea()
        }
        .foregroundStyle(BookStyle.light)
        .sheet(isPresented: $showingHistory) {
            HistoryView(readings: readings)
        }
        .sensoryFeedback(.selection, trigger: readings.first?.id)
    }

    private var topBar: some View {
        HStack {
            Image(systemName: "book.closed")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(BookStyle.gold)
                .frame(width: 44, height: 44)
                .background(.white.opacity(0.035), in: Circle())
                .overlay { Circle().strokeBorder(BookStyle.agedGold.opacity(0.44)) }
                .accessibilityHidden(true)

            Spacer()
            Button {
                showingHistory = true
            } label: {
                Label("翻閱紀錄", systemImage: "clock.arrow.circlepath")
                    .font(.footnote.weight(.medium))
                    .padding(.horizontal, 13)
                    .frame(minHeight: 44)
                    .background(.white.opacity(0.035), in: Capsule())
                    .overlay { Capsule().strokeBorder(BookStyle.agedGold.opacity(0.48)) }
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("book.history")
        }
    }

    private var introduction: some View {
        VStack(spacing: 12) {
            Text("解答之書")
                .font(BookStyle.serif(.largeTitle, weight: .semibold))
                .tracking(7)
                .padding(.leading, 7)
                .accessibilityAddTraits(.isHeader)
            Text("在心裡想一個問題，然後翻開這本書。")
                .font(.subheadline)
                .foregroundStyle(BookStyle.muted)
                .multilineTextAlignment(.center)
        }
    }

    private var book: some View {
        BookBinding(isOpen: answer != nil) {
            if let answer {
                AnswerPage(answer: answer)
                    .accessibilityFocused($answerFocused)
                    .id(answer.id)
                    .transition(
                        reduceMotion ? .opacity : .asymmetric(
                            insertion: .modifier(
                                active: FlipEffect(angle: -42, opacity: 0),
                                identity: FlipEffect(angle: 0, opacity: 1)
                            ),
                            removal: .opacity
                        )
                    )
            } else {
                BookCover()
                    .transition(.opacity)
                    .accessibilityHidden(true)
            }
        }
    }

    private var drawButton: some View {
        Button(action: drawAnswer) {
            HStack(spacing: 10) {
                Image(systemName: "book")
                Text(answer == nil ? "翻開解答之書" : "再翻一頁")
            }
            .font(.headline.weight(.semibold))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .padding(.horizontal, 12)
            .foregroundStyle(BookStyle.ink)
            .background(BookStyle.gold, in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("book.draw")
    }

    private func drawAnswer() {
        let recent = readings
        guard let next = Answer.draw(excluding: answer?.id ?? recent.first?.pageID) else { return }
        withAnimation(.easeInOut(duration: reduceMotion ? 0.16 : 0.34)) {
            answer = next
        }
        let updated = [Reading(pageID: next.id)] + recent.prefix(39)
        if let encoded = try? JSONEncoder().encode(updated) {
            savedReadings = encoded
        }
        answerFocused = true
    }
}
