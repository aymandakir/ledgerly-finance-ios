import Foundation

@Observable
final class TransactionsViewModel {
    private let store: LedgerStore

    var searchText: String = ""

    init(store: LedgerStore) {
        self.store = store
    }

    /// All transactions filtered by search, grouped by calendar day (newest first).
    var groupedTransactions: [(date: Date, transactions: [Transaction])] {
        let calendar = Calendar.current
        let filtered = filteredTransactions

        let grouped = Dictionary(grouping: filtered) {
            calendar.startOfDay(for: $0.date)
        }

        return grouped
            .sorted { $0.key > $1.key }
            .map { (date: $0.key, transactions: $0.value.sorted { $0.date > $1.date }) }
    }

    func delete(_ transaction: Transaction) {
        store.deleteTransaction(transaction)
    }

    func deleteFromGroup(at offsets: IndexSet, dayTransactions: [Transaction]) {
        store.deleteTransactions(at: offsets, from: dayTransactions)
    }

    // MARK: - Private

    private var filteredTransactions: [Transaction] {
        guard !searchText.isEmpty else { return store.transactions }
        let query = searchText.lowercased()
        return store.transactions.filter { txn in
            txn.category.displayName.lowercased().contains(query) ||
            (txn.note?.lowercased().contains(query) ?? false)
        }
    }
}
