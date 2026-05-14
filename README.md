# Ledgerly 💳

Ledgerly is a clean, local-first personal finance tracker for iOS. It helps you log expenses, visualize spending by category, and stay within your monthly budget — all without linking a bank account.

> MVP status: 🚧 In active development – core features are being built.

***

## ✨ Features

- **Manual transaction logging** – Add income and expenses with amount, category, date, and optional notes in a few taps.
- **Category budgets** – Set monthly budget limits per category and see how close you are at a glance.
- **Bento-style dashboard** – Mosaic of cards showing this month's balance, top spending category, budget remaining, and recent transactions.
- **Spending insights** – Bar and line charts powered by Swift Charts showing daily and monthly trends.
- **Dark mode first** – Crafted for comfortable nighttime finance reviews, fully adaptive to system theme.
- **Local-first & private** – All data lives on your device. No account, no sync, no cloud required.

***

## 🧠 Concept & Goals

Ledgerly is built as a portfolio-quality app to explore:

- **Finance UX simplicity** – The best budgeting apps have no friction. Log a transaction in two taps.
- **Bento grid layouts** – Inspired by modern dashboard aesthetics, where a mosaic of cards surfaces the most important numbers at a glance.
- **Data visualization with SwiftUI** – Charts integration, animated bar graphs, trend lines.
- **Clean iOS architecture** – MVVM with a single source of truth, ready to extend with Supabase sync.

This project is intentionally scoped as an MVP so new features can be added incrementally.

***

## 🛠 Tech Stack

- **Language:** Swift, SwiftUI
- **Architecture:** MVVM
- **Minimum iOS:** iOS 17+
- **Storage (MVP):** SwiftData for local persistence
- **Charts:** Swift Charts (bar, line, area)
- **Design System:**
  - Color tokens (dark mode-first, light mode adaptive)
  - Typography helpers (`.ld.*` font scale)
  - Reusable `BentoCard` grid component
- **Backend (Planned):** Supabase (Postgres + Auth + Realtime sync)

***

## 📁 Project Structure

```
Ledgerly/
  ├─ LedgerlyApp.swift
  ├─ Models/
  │   ├─ Transaction.swift
  │   └─ Category.swift
  ├─ ViewModels/
  │   ├─ DashboardViewModel.swift
  │   ├─ TransactionsViewModel.swift
  │   └─ InsightsViewModel.swift
  ├─ Views/
  │   ├─ Dashboard/
  │   ├─ Transactions/
  │   └─ Insights/
  ├─ Services/
  │   └─ Persistence/
  ├─ DesignSystem/
  │   ├─ Colors.swift
  │   ├─ Typography.swift
  │   └─ Components/
  │       ├─ BentoCard.swift
  │       └─ CategoryBadge.swift
  └─ Resources/
      └─ Assets.xcassets
```

***

## 🧩 Core Screens (MVP)

- **Dashboard**
  - Bento grid with: net balance card, top spending category, monthly budget progress, recent 3 transactions
- **Transactions**
  - Full list with date, category icon, amount, and note
  - Swipe to delete, tap to edit
  - Add transaction sheet (amount, category, date, note)
- **Insights**
  - Bar chart: daily spending over the last 30 days
  - Category breakdown (pie/donut or stacked bar)
  - Simple stats: total spent this month, average per day, biggest expense

***

## 🚀 Getting Started

### Prerequisites

- Xcode 16.x or later
- iOS 17+ simulator or device
- Swift 5.9+

### Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR_GITHUB_USERNAME/ledgerly-ios.git
   cd ledgerly-ios
   ```

2. Open the project in Xcode:

   ```bash
   open Ledgerly.xcodeproj
   ```

3. Build & run on simulator (⌘ + R).

### Optional: Supabase Setup (Planned)

> Supabase integration is planned but optional for the MVP.

1. Create a Supabase project at https://supabase.com
2. Create tables: `transactions`, `categories`, `budgets`
3. Add your Supabase URL and anon key to `Secrets.xcconfig` (not committed)
4. Wire up sync in `SupabaseSyncService`

***

## 🧪 Testing

- Unit tests for:
  - `Transaction` and `Category` models
  - `DashboardViewModel` budget calculations
  - `InsightsViewModel` aggregation helpers
- Snapshot tests (planned) for key screens

Run tests from Xcode (⌘ + U).

***

## 🧱 Roadmap

- [ ] Recurring transaction support
- [ ] Supabase cloud sync across devices
- [ ] CSV export
- [ ] Home screen widget (spending summary)
- [ ] Budget alerts via local notifications
- [ ] Multi-currency support

***

## 🎨 Design

- **Design style:** Dark-first Bento grid, bold numbers, card-based layout with subtle borders.
- **Color system:** Deep neutral backgrounds, vibrant category colors as accents only.
- **Typography:** Tabular figures for amounts, rounded sans-serif for labels.

Figma file: `LINK_TO_FIGMA_HERE` (if public).

***

## 📸 Screenshots

> Add screenshots or GIFs here once UI is ready.

| Dashboard | Transactions | Insights |
|-----------|--------------|----------|
| IMAGE_1   | IMAGE_2      | IMAGE_3  |

***

## 📄 License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.
