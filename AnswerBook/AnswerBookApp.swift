import SwiftUI

@main
struct AnswerBookApp: App {
    var body: some Scene {
        WindowGroup {
            BookView()
                .preferredColorScheme(.dark)
        }
    }
}
