import SwiftUI
import Charts

struct InsightsView: View {
    @State private var vm: InsightsViewModel

    init(store: LedgerStore) {
        _vm = State(initialValue: InsightsViewModel(store: store))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    periodPicker
                    dailyExpenseChart
                    categoryBreakdownSection
                    statsSection
                }
                .padding()
            }
            .background(Color.ld.background)
            .navigationTitle("Insights")
        }
    }

    // MARK: - Period Picker

    private var periodPicker: some View {
        Picker("Period", selection: $vm.selectedPeriod) {
            ForEach(InsightsViewModel.Period.allCases) { period in
                Text(period.rawValue).tag(period)
            }
        }
        .pickerStyle(.segmented)
    }

    // MARK: - Daily Expense Chart

    private var dailyExpenseChart: some View {
        BentoCard(title: "Daily Spending", icon: "chart.bar.fill") {
            Chart(vm.dailyExpenseData, id: \.date) { item in
                BarMark(
                    x: .value("Day", item.date, unit: .day),
                    y: .value("Amount", item.total)
                )
                .foregroundStyle(Color.ld.accent.gradient)
                .cornerRadius(4)
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisValueLabel {
                        if let amount = value.as(Double.self) {
                            Text(amount, format: .currency(code: "USD").precision(.fractionLength(0)))
                                .font(.ld.caption)
                        }
                    }
                    AxisGridLine()
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: max(vm.selectedPeriod.dayCount / 7, 1))) { _ in
                    AxisValueLabel(format: .dateTime.month(.abbreviated).day())
                    AxisGridLine()
                }
            }
            .frame(height: 200)
        }
    }

    // MARK: - Category Breakdown

    private var categoryBreakdownSection: some View {
        BentoCard(title: "By Category", icon: "square.grid.2x2.fill") {
            VStack(spacing: 12) {
                ForEach(vm.categoryBreakdown, id: \.category) { item in
                    HStack(spacing: 10) {
                        Image(systemName: item.category.iconName)
                            .foregroundStyle(item.category.color)
                            .frame(width: 24)
                        Text(item.category.displayName)
                            .font(.ld.body)
                            .frame(width: 100, alignment: .leading)
                        ProgressView(value: item.total, total: vm.maxCategoryTotal)
                            .tint(item.category.color)
                        Text(item.total, format: .currency(code: "USD"))
                            .font(.ld.amount)
                            .foregroundStyle(Color.ld.textPrimary)
                            .frame(width: 80, alignment: .trailing)
                    }
                }
            }
        }
    }

    // MARK: - Stats Cards

    private var statsSection: some View {
        let statColumns = [GridItem(.flexible()), GridItem(.flexible())]

        return LazyVGrid(columns: statColumns, spacing: 12) {
            BentoCard(title: "Total Spent", icon: "creditcard.fill", accentColor: .red) {
                Text(vm.totalSpent, format: .currency(code: "USD"))
                    .font(.ld.title)
                    .foregroundStyle(Color.ld.textPrimary)
            }

            BentoCard(title: "Avg / Day", icon: "calendar", accentColor: .blue) {
                Text(vm.averagePerDay, format: .currency(code: "USD"))
                    .font(.ld.title)
                    .foregroundStyle(Color.ld.textPrimary)
            }

            if let biggest = vm.biggestExpense {
                BentoCard(title: "Biggest Expense", icon: "exclamationmark.triangle.fill", accentColor: .orange) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(biggest.absAmount, format: .currency(code: "USD"))
                            .font(.ld.title)
                            .foregroundStyle(Color.ld.textPrimary)
                        Text(biggest.note ?? biggest.category.displayName)
                            .font(.ld.caption)
                            .foregroundStyle(Color.ld.textMuted)
                    }
                }
                .gridCellColumns(2)
            }
        }
    }
}

#Preview {
    InsightsView(store: LedgerStore())
}
