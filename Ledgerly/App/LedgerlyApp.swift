/*
 ┌──────────────────────────────────────────────────────────────────────┐
 │  LEDGERLY — Personal Finance Tracker                               │
 │  Architecture: MVVM · SwiftUI · iOS 17+                            │
 ├──────────────────────────────────────────────────────────────────────┤
 │                                                                     │
 │  Layer          Location                  Notes                     │
 │  ─────────────  ────────────────────────  ────────────────────────  │
 │  Models         Models/                   Transaction, Category     │
 │  Services       Services/LedgerStore      @Observable, JSON I/O    │
 │  ViewModels     ViewModels/               One per tab/feature       │
 │  Views          Views/{Dashboard,         SwiftUI views with        │
 │                   Transactions, Insights}  Bento card layout        │
 │  Design System  DesignSystem/             Colors, Typography,       │
 │                                            BentoCard, CategoryBadge │
 │                                                                     │
 │  Data Flow                                                          │
 │  ──────────                                                         │
 │  LedgerlyApp creates a single LedgerStore (source of truth).        │
 │  It's injected into ContentView and passed to each tab view.        │
 │  ViewModels wrap the store with tab-specific computed properties.   │
 │  Persistence: JSON file in Documents dir, loaded on init.           │
 │                                                                     │
 │  Dependencies: None — SwiftUI + Swift Charts only.                  │
 └──────────────────────────────────────────────────────────────────────┘
 */

import SwiftUI

@main
struct LedgerlyApp: App {
    @State private var store = LedgerStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
