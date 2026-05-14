import SwiftUI

struct DashboardView: View {
    @State private var vm: DashboardViewModel

    init(store: LedgerStore) {
        _vm = State(initialValue: DashboardViewModel(store: store))
    }

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    // Large card — net balance (spans full width)
                    BentoCard(title: "Net Balance", icon: "dollarsign.circle.fill") {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(vm.netBalance, format: .currency(code: "USD"))
                                .font(.ld.amountLarge)
                                .foregroundStyle(vm.netBalance >= 0 ? .green : .red)

                            HStack(spacing: 16) {
                                Label {
                                    Text(vm.totalIncome, format: .currency(code: "USD"))
                                } icon: {
                                    Image(systemName: "arrow.down.circle.fill")
                                        .foregroundStyle(.green)
                                }
                                Label {
                                    Text(abs(vm.totalExpenses), format: .currency(code: "USD"))
                                } icon: {
                                    Image(systemName: "arrow.up.circle.fill")
                                        .foregroundStyle(.red)
                                }
                            }
                            .font(.ld.caption)
                            .foregroundStyle(Color.ld.textMuted)
                        }
                    }
                    .gridCellColumns(2)

                    // Medium card — top spending category
                    BentoCard(title: "Top Spending", icon: "flame.fill", accentColor: .orange) {
                        if let category = vm.topSpendingCategory {
                            VStack(alignment: .leading, spacing: 6) {
                                CategoryBadge(category: category)
                                Text(vm.topSpendingAmount, format: .currency(code: "USD"))
                                    .font(.ld.amount)
                                    .foregroundStyle(Color.ld.textPrimary)
                            }
                        } else {
                            Text("No data")
                                .font(.ld.body)
                                .foregroundStyle(Color.ld.textMuted)
                        }
                    }

                    // Medium card — budget progress
                    BentoCard(title: "Budget Used", icon: "chart.bar.fill") {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("\(Int(vm.budgetProgress * 100))%")
                                .font(.ld.title)
                                .foregroundStyle(Color.ld.textPrimary)

                            ProgressView(value: vm.budgetProgress)
                                .tint(vm.budgetProgress > 0.8 ? .red : Color.ld.accent)
                        }
                    }

                    // Wide card — recent transactions
                    BentoCard(title: "Recent Transactions", icon: "clock.fill") {
                        VStack(spacing: 0) {
                            ForEach(vm.recentTransactions) { txn in
                                HStack {
                                    Image(systemName: txn.category.iconName)
                                        .foregroundStyle(txn.category.color)
                                        .frame(width: 28)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(txn.note ?? txn.category.displayName)
                                            .font(.ld.body)
                                            .lineLimit(1)
                                        Text(txn.date, style: .date)
                                            .font(.ld.caption)
                                            .foregroundStyle(Color.ld.textMuted)
                                    }
                                    Spacer()
                                    Text(txn.amount, format: .currency(code: "USD"))
                                        .font(.ld.amount)
                                        .foregroundStyle(txn.isIncome ? .green : .red)
                                }
                                .padding(.vertical, 6)

                                if txn.id != vm.recentTransactions.last?.id {
                                    Divider()
                                }
                            }
                        }
                    }
                    .gridCellColumns(2)
                }
                .padding()
            }
            .background(Color.ld.background)
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView(store: LedgerStore())
}
