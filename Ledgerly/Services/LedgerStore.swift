import Foundation
import SwiftUI

/// Central data store for all transactions.
/// Persists to JSON in the app's documents directory and seeds sample data on first launch.
@Observable
final class LedgerStore {
    private(set) var transactions: [Transaction] = []

    private let fileName = "ledgerly_transactions.json"

    init() {
        loadFromDisk()
        if transactions.isEmpty {
            seedSampleData()
        }
    }

    // MARK: - CRUD

    func addTransaction(_ transaction: Transaction) {
        transactions.append(transaction)
        saveToDisk()
    }

    func updateTransaction(_ transaction: Transaction) {
        guard let index = transactions.firstIndex(where: { $0.id == transaction.id }) else { return }
        transactions[index] = transaction
        saveToDisk()
    }

    func deleteTransaction(_ transaction: Transaction) {
        transactions.removeAll { $0.id == transaction.id }
        saveToDisk()
    }

    func deleteTransactions(at offsets: IndexSet, from source: [Transaction]) {
        let idsToDelete = offsets.map { source[$0].id }
        transactions.removeAll { idsToDelete.contains($0.id) }
        saveToDisk()
    }

    // MARK: - Insight Helpers

    var totalIncomeThisMonth: Double {
        transactionsThisMonth
            .filter(\.isIncome)
            .reduce(0) { $0 + $1.amount }
    }

    var totalExpensesThisMonth: Double {
        transactionsThisMonth
            .filter(\.isExpense)
            .reduce(0) { $0 + $1.amount }
    }

    var netBalanceThisMonth: Double {
        totalIncomeThisMonth + totalExpensesThisMonth
    }

    func expenses(for category: Category, thisMonth: Bool = true) -> Double {
        let source = thisMonth ? transactionsThisMonth : transactions
        return source
            .filter { $0.category == category && $0.isExpense }
            .reduce(0) { $0 + $1.amount }
    }

    /// Returns daily expense totals for the last N days, sorted chronologically.
    func dailyExpenses(lastDays: Int) -> [(date: Date, total: Double)] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        guard let startDate = calendar.date(byAdding: .day, value: -(lastDays - 1), to: today) else { return [] }

        let relevantTransactions = transactions.filter {
            $0.isExpense && $0.date >= startDate
        }

        // Bucket by day
        var buckets: [Date: Double] = [:]
        for day in 0..<lastDays {
            if let date = calendar.date(byAdding: .day, value: day, to: startDate) {
                buckets[calendar.startOfDay(for: date)] = 0
            }
        }
        for txn in relevantTransactions {
            let day = calendar.startOfDay(for: txn.date)
            buckets[day, default: 0] += abs(txn.amount)
        }

        return buckets
            .sorted { $0.key < $1.key }
            .map { (date: $0.key, total: $0.value) }
    }

    // MARK: - Private Helpers

    private var transactionsThisMonth: [Transaction] {
        let calendar = Calendar.current
        let now = Date.now
        return transactions.filter {
            calendar.isDate($0.date, equalTo: now, toGranularity: .month)
        }
    }

    // MARK: - Persistence

    private var fileURL: URL {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }

    private func saveToDisk() {
        do {
            let data = try JSONEncoder().encode(transactions)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("[LedgerStore] Save failed: \(error.localizedDescription)")
        }
    }

    private func loadFromDisk() {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return }
        do {
            let data = try Data(contentsOf: fileURL)
            transactions = try JSONDecoder().decode([Transaction].self, from: data)
        } catch {
            print("[LedgerStore] Load failed: \(error.localizedDescription)")
        }
    }

    // MARK: - Sample Data

    private func seedSampleData() {
        let calendar = Calendar.current
        let today = Date.now

        func daysAgo(_ n: Int) -> Date {
            calendar.date(byAdding: .day, value: -n, to: today) ?? today
        }

        transactions = [
            Transaction(date: daysAgo(0),  amount:  3200, category: .income,        note: "Salary"),
            Transaction(date: daysAgo(1),  amount:  -42,  category: .food,          note: "Grocery run"),
            Transaction(date: daysAgo(1),  amount:  -8.5, category: .food,          note: "Morning coffee"),
            Transaction(date: daysAgo(2),  amount:  -15,  category: .transport,     note: "Uber ride"),
            Transaction(date: daysAgo(3),  amount: -900,  category: .housing,       note: "Rent share"),
            Transaction(date: daysAgo(3),  amount:  -35,  category: .entertainment, note: "Concert tickets"),
            Transaction(date: daysAgo(5),  amount:  -60,  category: .health,        note: "Pharmacy"),
            Transaction(date: daysAgo(6),  amount: -120,  category: .shopping,      note: "New headphones"),
            Transaction(date: daysAgo(7),  amount:  -22,  category: .food,          note: "Sushi dinner"),
            Transaction(date: daysAgo(8),  amount:  -9.9, category: .entertainment, note: "Streaming sub", isRecurring: true),
            Transaction(date: daysAgo(10), amount:  450,  category: .income,        note: "Freelance gig"),
            Transaction(date: daysAgo(12), amount:  -75,  category: .shopping,      note: "Running shoes"),
            Transaction(date: daysAgo(14), amount:  -30,  category: .transport,     note: "Gas station"),
            Transaction(date: daysAgo(18), amount:  -18,  category: .food,          note: "Pizza night"),
            Transaction(date: daysAgo(25), amount:  -55,  category: .health,        note: "Gym membership", isRecurring: true),
        ]

        saveToDisk()
    }
}
