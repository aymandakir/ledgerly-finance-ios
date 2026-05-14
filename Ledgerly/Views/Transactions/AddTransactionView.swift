import SwiftUI

struct AddTransactionView: View {
    let store: LedgerStore
    @Environment(\.dismiss) private var dismiss

    @State private var amountText = ""
    @State private var isExpense = true
    @State private var category: Category = .food
    @State private var date = Date.now
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Amount") {
                    HStack {
                        Picker("Type", selection: $isExpense) {
                            Text("Expense").tag(true)
                            Text("Income").tag(false)
                        }
                        .pickerStyle(.segmented)
                    }

                    TextField("0.00", text: $amountText)
                        .keyboardType(.decimalPad)
                        .font(.ld.amountLarge)
                        .multilineTextAlignment(.center)
                }

                Section("Details") {
                    Picker("Category", selection: $category) {
                        ForEach(Category.allCases) { cat in
                            Label(cat.displayName, systemImage: cat.iconName)
                                .tag(cat)
                        }
                    }

                    DatePicker("Date", selection: $date, displayedComponents: .date)

                    TextField("Note (optional)", text: $note)
                }
            }
            .navigationTitle("New Transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveTransaction() }
                        .disabled(amountText.isEmpty)
                        .fontWeight(.semibold)
                }
            }
        }
    }

    private func saveTransaction() {
        guard let value = Double(amountText), value > 0 else { return }
        let signedAmount = isExpense ? -value : value
        let txn = Transaction(
            date: date,
            amount: signedAmount,
            category: isExpense ? category : .income,
            note: note.isEmpty ? nil : note
        )
        store.addTransaction(txn)
        dismiss()
    }
}

#Preview {
    AddTransactionView(store: LedgerStore())
}
