import Foundation

@Observable
final class DashboardViewModel {
    private let store: LedgerStore

    init(store: LedgerStore) {
        self.store = store
    }

    var netBalance: Double {
        store.netBalanceThisMonth
    }

    var totalIncome: Double {
        store.totalIncomeThisMonth
    }

    var totalExpenses: Double {
        store.totalExpensesThisMonth
    }

    /// The category where the user spent the most this month (by absolute value).
    var topSpendingCategory: Category? {
        Category.allCases
            .filter { $0 != .income }
            .max { abs(store.expenses(for: $0)) < abs(store.expenses(for: $1)) }
    }

    var topSpendingAmount: Double {
        guard let top = topSpendingCategory else { return 0 }
        return abs(store.expenses(for: top))
    }

    var recentTransactions: [Transaction] {
        Array(
            store.transactions
                .sorted { $0.date > $1.date }
                .prefix(5)
        )
    }

    /// Simple budget progress: expenses as a fraction of income (clamped 0–1).
    var budgetProgress: Double {
        guard totalIncome > 0 else { return 0 }
        return min(abs(totalExpenses) / totalIncome, 1.0)
    }
}
