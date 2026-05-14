import Foundation

@Observable
final class InsightsViewModel {
    private let store: LedgerStore

    var selectedPeriod: Period = .thirtyDays

    enum Period: String, CaseIterable, Identifiable {
        case sevenDays   = "7D"
        case thirtyDays  = "30D"
        case threeMonths = "3M"

        var id: String { rawValue }

        var dayCount: Int {
            switch self {
            case .sevenDays:   7
            case .thirtyDays:  30
            case .threeMonths: 90
            }
        }
    }

    init(store: LedgerStore) {
        self.store = store
    }

    // MARK: - Chart Data

    var dailyExpenseData: [(date: Date, total: Double)] {
        store.dailyExpenses(lastDays: selectedPeriod.dayCount)
    }

    // MARK: - Category Breakdown

    /// Each expense category with its total spend, sorted highest first.
    var categoryBreakdown: [(category: Category, total: Double)] {
        Category.allCases
            .filter { $0 != .income }
            .map { cat in (category: cat, total: abs(store.expenses(for: cat))) }
            .filter { $0.total > 0 }
            .sorted { $0.total > $1.total }
    }

    /// Max category total — used as the denominator for progress bars.
    var maxCategoryTotal: Double {
        categoryBreakdown.first?.total ?? 1
    }

    // MARK: - Stat Cards

    var totalSpent: Double {
        abs(store.totalExpensesThisMonth)
    }

    var averagePerDay: Double {
        let calendar = Calendar.current
        let day = calendar.component(.day, from: .now)
        guard day > 0 else { return 0 }
        return totalSpent / Double(day)
    }

    var biggestExpense: Transaction? {
        store.transactions
            .filter { $0.isExpense && Calendar.current.isDate($0.date, equalTo: .now, toGranularity: .month) }
            .min { $0.amount < $1.amount } // most negative = biggest expense
    }
}
