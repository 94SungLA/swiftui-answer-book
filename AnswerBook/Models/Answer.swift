import Foundation

struct Answer: Identifiable {
    enum Motif {
        case sun, moon, compass, leaf, lantern, wind

        var symbol: String {
            switch self {
            case .sun: "sun.max"
            case .moon: "moon.stars"
            case .compass: "location.north.circle"
            case .leaf: "leaf"
            case .lantern: "flame"
            case .wind: "wind"
            }
        }
    }

    let id: Int
    let title: String
    let prompt: String
    let motif: Motif

    var pageNumber: String { id.formatted(.number.precision(.integerLength(2))) }

    static func draw(excluding previousID: Int?) -> Self? {
        pages.filter { $0.id != previousID }.randomElement()
    }

    static let pages: [Self] = [
        .init(id: 1, title: "先走一小步。", prompt: "把最難的選擇拆小，今天只做十分鐘就能完成的那一步。", motif: .sun),
        .init(id: 2, title: "明天再問一次。", prompt: "留一晚給自己。醒來後，看看這個問題是不是還一樣重要。", motif: .moon),
        .init(id: 3, title: "換個方向看看。", prompt: "如果原本那條路暫時走不通，寫下一個你還沒試過的做法。", motif: .compass),
        .init(id: 4, title: "有些事值得等待。", prompt: "先說清楚你在等什麼，再選一個日期回頭看看有沒有進展。", motif: .leaf),
        .init(id: 5, title: "你可以先拒絕。", prompt: "想想答應之後，你得挪走什麼時間。如果那件事更重要，就先保留它。", motif: .lantern),
        .init(id: 6, title: "把話說清楚。", prompt: "把你期待的結果說成一句話，再請對方說說他理解的是什麼。", motif: .wind),
        .init(id: 7, title: "現在就試試。", prompt: "挑一個即使失敗也可以回頭的小實驗，看看實際會發生什麼。", motif: .sun),
        .init(id: 8, title: "先讓自己安靜。", prompt: "暫時放下手邊的事，給自己五分鐘，再寫下第一個浮現的想法。", motif: .moon),
        .init(id: 9, title: "問問熟悉你的人。", prompt: "把你正在猶豫的兩個選項講清楚，聽聽對方看見了哪些差別。", motif: .compass),
        .init(id: 10, title: "整理好再出發。", prompt: "列出已經知道的事和還需要查明的事，先補上最關鍵的一項。", motif: .leaf),
        .init(id: 11, title: "留一條退路。", prompt: "先想好可以在哪一步停下來，有了退出方式，決定會容易一些。", motif: .lantern),
        .init(id: 12, title: "放下其中一件事。", prompt: "看看有哪些事可以晚點再做。先把注意力留給眼前的選擇。", motif: .wind),
        .init(id: 13, title: "值得再試一次。", prompt: "找出上次卡住的那一步，這次先改一個條件，再看看結果。", motif: .sun),
        .init(id: 14, title: "今天到這裡就好。", prompt: "把還沒解決的部分寫下來，讓明天的你知道要從哪裡接手。", motif: .moon),
        .init(id: 15, title: "你有第三個選項。", prompt: "試著把兩個選項各取一部分。寫出一個同時保留兩邊優點的做法。", motif: .compass),
        .init(id: 16, title: "給它多一點時間。", prompt: "如果剛做過調整，先觀察一段時間，等多一點線索再決定。", motif: .leaf),
        .init(id: 17, title: "從你在意的事開始。", prompt: "寫下這件事最不能犧牲的一點，再用它衡量手上的選項。", motif: .lantern),
        .init(id: 18, title: "先聽完再回答。", prompt: "留一點空間問對方怎麼想。新聽到的資訊也許會改變你想問的問題。", motif: .wind),
        .init(id: 19, title: "可以選簡單的。", prompt: "挑一個能用手邊的時間和工具做到的方案，先看看它能解決多少。", motif: .sun),
        .init(id: 20, title: "暫時保留答案。", prompt: "替自己訂個回覆時間。在那之前，只收集會影響決定的資訊。", motif: .moon),
        .init(id: 21, title: "回到最初的理由。", prompt: "想起你開始這件事的原因，再問自己現在的選擇是否還指向那裡。", motif: .compass),
        .init(id: 22, title: "把節奏放慢。", prompt: "把原來打算一次完成的事分成兩次，做完第一段再決定下一段。", motif: .leaf),
        .init(id: 23, title: "讓別人幫一點忙。", prompt: "找出最不熟悉的一部分，請一個有經驗的人示範一次。", motif: .lantern),
        .init(id: 24, title: "先去走一走。", prompt: "離開原來的位置幾分鐘。回來時，試著用一句更短的話重寫你的問題。", motif: .wind),
    ]
}

struct Reading: Identifiable, Codable {
    var id = UUID()
    let pageID: Int
    var date = Date()
}
