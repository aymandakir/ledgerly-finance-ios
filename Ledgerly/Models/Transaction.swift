import Foundation

struct Transaction: Identifiable, Codable, Equatable {
    let id: UUID
    var date: Date
    var amount: Double      // positive = income, negative = expense
    var category: Category
    var note: String?
    var isRecurring: Bool

    init(
        id: UUID = UUID(),
        date: Date = .now,
        amount: Double,
        category: Category,
        note: String? = nil,
        isRecurring: Bool = false
    ) {
        self.id = id
        self.date = date
        self.amount = amount
        self.category = category
        self.note = note
        self.isRecurring = isRecurring
    }

    var isExpense: Bool { amount < 0 }
    var isIncome: Bool { amount > 0 }
    var absAmount: Double { abs(amount) }
}
