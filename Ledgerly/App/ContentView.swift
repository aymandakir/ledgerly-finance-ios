import SwiftUI

struct ContentView: View {
    let store: LedgerStore

    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "house.fill") {
                DashboardView(store: store)
            }

            Tab("Transactions", systemImage: "list.bullet.rectangle.fill") {
                TransactionsView(store: store)
            }

            Tab("Insights", systemImage: "chart.bar.xaxis") {
                InsightsView(store: store)
            }
        }
        .tint(Color.ld.accent)
    }
}

#Preview {
    ContentView(store: LedgerStore())
}
