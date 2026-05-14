import SwiftUI

struct TransactionsView: View {
    let store: LedgerStore
    @State private var vm: TransactionsViewModel
    @State private var showingAddSheet = false

    init(store: LedgerStore) {
        self.store = store
        _vm = State(initialValue: TransactionsViewModel(store: store))
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.groupedTransactions, id: \.date) { group in
                    Section {
                        ForEach(group.transactions) { txn in
                            TransactionRow(transaction: txn)
                        }
                        .onDelete { offsets in
                            vm.deleteFromGroup(at: offsets, dayTransactions: group.transactions)
                        }
                    } header: {
                        Text(group.date, format: .dateTime.month(.wide).day().year())
                            .font(.ld.caption)
                    }
                }
            }
            .searchable(text: $vm.searchText, prompt: "Search by note or category")
            .navigationTitle("Transactions")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.ld.title)
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTransactionView(store: store)
            }
            .overlay {
                if vm.groupedTransactions.isEmpty {
                    ContentUnavailableView(
                        "No Transactions",
                        systemImage: "tray",
                        description: Text("Tap + to add your first transaction.")
                    )
                }
            }
        }
    }
}

// MARK: - Transaction Row

private struct TransactionRow: View {
    let transaction: Transaction

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: transaction.category.iconName)
                .font(.ld.headline)
                .foregroundStyle(transaction.category.color)
                .frame(width: 36, height: 36)
                .background(transaction.category.color.opacity(0.12), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.note ?? transaction.category.displayName)
                    .font(.ld.body)
                    .lineLimit(1)
                Text(transaction.category.displayName)
                    .font(.ld.caption)
                    .foregroundStyle(Color.ld.textMuted)
            }

            Spacer()

            Text(transaction.amount, format: .currency(code: "USD"))
                .font(.ld.amount)
                .foregroundStyle(transaction.isIncome ? .green : .red)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    TransactionsView(store: LedgerStore())
}
