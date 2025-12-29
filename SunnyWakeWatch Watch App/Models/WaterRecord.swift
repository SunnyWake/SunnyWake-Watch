import Foundation

struct WaterRecord: Codable, Identifiable {
    let id: UUID
    let date: Date
    var amount: Int

    init(date: Date = Date(), amount: Int = 0) {
        self.id = UUID()
        self.date = date
        self.amount = amount
    }
}