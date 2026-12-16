import SwiftUI

struct HistoryView: View {
    let readings: [Reading]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Group {
                if readings.isEmpty {
                    ContentUnavailableView(
                        "還沒有翻閱紀錄",
                        systemImage: "book.closed",
                        description: Text("翻開第一頁後，抽到的答語就會出現在這裡。")
                    )
                } else {
                    List(readings) { reading in
                        if let answer = Answer.pages.first(where: { $0.id == reading.pageID }) {
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: answer.motif.symbol)
                                    .foregroundStyle(BookStyle.gold)
                                    .frame(width: 30)
                                    .accessibilityHidden(true)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(answer.title)
                                        .font(.headline)
                                    Text(answer.prompt)
                                        .font(.subheadline)
                                        .foregroundStyle(BookStyle.muted)
                                }
                                Spacer(minLength: 4)
                                Text(reading.date, format: .dateTime.month().day().hour().minute())
                                    .font(.caption)
                                    .foregroundStyle(BookStyle.muted)
                            }
                            .padding(.vertical, 7)
                            .listRowBackground(Color.clear)
                            .accessibilityElement(children: .combine)
                            .accessibilityIdentifier("book.history.reading")
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(BookStyle.background)
            .navigationTitle("翻閱紀錄")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") { dismiss() }
                        .tint(BookStyle.gold)
                }
            }
        }
    }
}
