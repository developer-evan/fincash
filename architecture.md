# FinCash — Architecture & Flow Guide

> **Purpose:** Blueprint for building FinCash step by step as a mid-level Flutter engineer.  
> **Phase 1:** UI + dummy data only (no real API).  
> **Phase 2:** Swap dummy repositories for real endpoints when backend is ready.

---

## 1. Product Overview

**FinCash** is a personal fintech mobile app for managing money: view balances, send/receive funds, track transactions, and manage profile/settings.

### Core Features (MVP)

| Feature | Description |
|---------|-------------|
| **Splash & Onboarding** | Brand intro, 2–3 slides explaining the app |
| **Auth** | Login, Register, Forgot Password (mock validation) |
| **Home Dashboard** | Total balance, quick actions, recent transactions |
| **Wallet** | Multiple accounts/wallets, balance per wallet |
| **Send Money** | Pick recipient → amount → confirm → success |
| **Receive Money** | Show QR / account details to receive |
| **Transactions** | Filterable history (all, income, expense) |
| **Profile & Settings** | User info, theme, logout |

### Out of Scope (Later)

- Real KYC / document upload
- Live payment gateways (Stripe, M-Pesa, etc.)
- Push notifications backend
- Biometric auth (can add in Phase 1.5)

---

## 2. Tech Stack

| Layer | Choice | Why |
|-------|--------|-----|
| **Framework** | Flutter 3.x (Dart 3.12+) | Already initialized |
| **Architecture** | Clean Architecture + Feature-first | Testable, scalable, industry standard |
| **State management** | `flutter_riverpod` | Simple, composable, great for learning |
| **Navigation** | `go_router` | Declarative routes, deep linking ready |
| **Local storage** | `shared_preferences` | Persist mock “logged in” session |
| **JSON / models** | Manual `fromJson` / `toJson` | Learn serialization before code gen |
| **UI** | Material 3 + custom design tokens | Modern fintech look |
| **Icons** | `iconsax` or Material Symbols | Polished icon set |
| **Charts** | `fl_chart` | Spending overview on dashboard |
| **Formatting** | `intl` | Currency & date formatting |

> **Learning note:** We start without code generation (`freezed`, `json_serializable`) so you understand models by hand. Add codegen in Phase 2 if the team prefers it.

---

## 3. High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│  Screens · Widgets · Riverpod Providers · go_router        │
└──────────────────────────┬──────────────────────────────────┘
                           │ reads/writes
┌──────────────────────────▼──────────────────────────────────┐
│                      DOMAIN LAYER                            │
│  Entities · Repository Interfaces · Use Cases (optional)     │
└──────────────────────────┬──────────────────────────────────┘
                           │ implemented by
┌──────────────────────────▼──────────────────────────────────┐
│                       DATA LAYER                             │
│  Models · Dummy Data Sources · Repository Implementations    │
└─────────────────────────────────────────────────────────────┘
```

### Dependency Rule

- **Presentation** depends on **Domain** (never on Data directly).
- **Data** implements **Domain** contracts.
- **Domain** has zero Flutter imports.

When APIs arrive, only the **Data** layer changes. UI and business rules stay the same.

---

## 4. Folder Structure

```
lib/
├── main.dart                      # App entry, ProviderScope, router
├── app.dart                       # MaterialApp.router, theme
│
├── core/                          # Shared across all features
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_assets.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── text_styles.dart
│   ├── utils/
│   │   ├── currency_formatter.dart
│   │   ├── date_formatter.dart
│   │   └── validators.dart
│   ├── widgets/
│   │   ├── app_button.dart
│   │   ├── app_text_field.dart
│   │   ├── balance_card.dart
│   │   ├── transaction_tile.dart
│   │   └── loading_overlay.dart
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   └── errors/
│       ├── failures.dart
│       └── app_exception.dart
│
├── data/                          # Data layer (dummy for now)
│   ├── models/                    # DTOs with fromJson/toJson
│   │   ├── user_model.dart
│   │   ├── wallet_model.dart
│   │   ├── transaction_model.dart
│   │   └── recipient_model.dart
│   ├── datasources/
│   │   ├── dummy_auth_data.dart
│   │   ├── dummy_wallet_data.dart
│   │   └── dummy_transaction_data.dart
│   └── repositories/
│       ├── auth_repository_impl.dart
│       ├── wallet_repository_impl.dart
│       └── transaction_repository_impl.dart
│
├── domain/                        # Business contracts
│   ├── entities/
│   │   ├── user.dart
│   │   ├── wallet.dart
│   │   ├── transaction.dart
│   │   └── recipient.dart
│   └── repositories/
│       ├── auth_repository.dart
│       ├── wallet_repository.dart
│       └── transaction_repository.dart
│
└── features/                      # Feature modules (UI)
    ├── splash/
    │   └── presentation/
    │       └── splash_screen.dart
    ├── onboarding/
    │   └── presentation/
    │       ├── onboarding_screen.dart
    │       └── widgets/
    ├── auth/
    │   └── presentation/
    │       ├── login_screen.dart
    │       ├── register_screen.dart
    │       ├── forgot_password_screen.dart
    │       └── providers/
    │           └── auth_provider.dart
    ├── home/
    │   └── presentation/
    │       ├── home_screen.dart
    │       ├── providers/
    │       │   └── home_provider.dart
    │       └── widgets/
    │           ├── balance_overview.dart
    │           ├── quick_actions.dart
    │           └── recent_transactions.dart
    ├── wallet/
    │   └── presentation/
    │       ├── wallet_screen.dart
    │       └── widgets/
    ├── send_money/
    │   └── presentation/
    │       ├── send_money_screen.dart
    │       ├── confirm_transfer_screen.dart
    │       └── success_screen.dart
    ├── receive_money/
    │   └── presentation/
    │       └── receive_money_screen.dart
    ├── transactions/
    │   └── presentation/
    │       ├── transactions_screen.dart
    │       └── widgets/
    ├── profile/
    │   └── presentation/
    │       ├── profile_screen.dart
    │       └── settings_screen.dart
    └── shell/
        └── presentation/
            └── main_shell.dart        # Bottom nav scaffold
```

---

## 5. Navigation & User Flows

### 5.1 App Launch Flow

```mermaid
flowchart TD
    A[App Start] --> B[Splash Screen]
    B --> C{First launch?}
    C -->|Yes| D[Onboarding]
    C -->|No| E{Logged in?}
    D --> F[Login / Register]
    E -->|No| F
    E -->|Yes| G[Main Shell - Home]
    F -->|Success| G
```

### 5.2 Authentication Flow

```mermaid
flowchart LR
    A[Login] --> B{Valid dummy credentials?}
    B -->|Yes| C[Save session locally]
    C --> D[Navigate to Home]
    B -->|No| E[Show error snackbar]
    A --> F[Register]
    F --> G[Create mock user in memory]
    G --> C
    A --> H[Forgot Password]
    H --> I[Show success message - mock]
```

**Dummy auth rules (Phase 1):**
- Login: `demo@fincash.com` / `password123`
- Register: any valid email + password ≥ 8 chars → auto-login
- Session stored in `SharedPreferences` key `is_logged_in`

### 5.3 Main App Shell (Bottom Navigation)

```mermaid
flowchart TD
    S[Main Shell] --> H[Home Tab]
    S --> W[Wallet Tab]
    S --> T[Transactions Tab]
    S --> P[Profile Tab]
    H --> SM[Send Money - push]
    H --> RM[Receive Money - push]
    W --> SM
```

| Tab | Icon | Screen |
|-----|------|--------|
| Home | `home` | Dashboard |
| Wallet | `account_balance_wallet` | Wallets list |
| Transactions | `receipt_long` | Full history |
| Profile | `person` | User & settings |

### 5.4 Send Money Flow

```mermaid
sequenceDiagram
    participant U as User
    participant S as SendMoneyScreen
    participant R as TransactionRepository
    participant D as DummyDataSource

    U->>S: Select recipient
    U->>S: Enter amount + note
    S->>S: Validate balance >= amount
    U->>S: Tap Confirm
    S->>R: sendMoney(recipientId, amount)
    R->>D: Deduct wallet, append transaction
    D-->>R: Success + new transaction
    R-->>S: Result
    S->>U: Success screen + navigate home
```

**Validation rules:**
- Amount > 0
- Amount ≤ selected wallet balance
- Recipient must exist in dummy list

### 5.5 Receive Money Flow

```mermaid
flowchart TD
    A[Receive Money Screen] --> B[Show user account ID]
    B --> C[Show QR placeholder]
    C --> D[Copy account details]
    D --> E[Share sheet - optional]
```

No backend call — static dummy account details from logged-in user.

### 5.6 Transactions Flow

```mermaid
flowchart TD
    A[Transactions Screen] --> B[Load from dummy repo]
    B --> C{Filter tab}
    C -->|All| D[Show all]
    C -->|Income| E[credit transactions]
    C -->|Expense| F[debit transactions]
    D --> G[Tap row → detail bottom sheet]
```

---

## 6. Domain Entities

### User
```dart
class User {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String avatarUrl;
  final String accountNumber;   // for receive money
}
```

### Wallet
```dart
class Wallet {
  final String id;
  final String name;            // e.g. "Main", "Savings"
  final double balance;
  final String currency;        // e.g. "USD", "KES"
  final String icon;            // emoji or icon key
}
```

### Transaction
```dart
enum TransactionType { credit, debit }

class Transaction {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String walletId;
  final String? recipientId;
  final String status;          // completed, pending, failed
}
```

### Recipient
```dart
class Recipient {
  final String id;
  final String name;
  final String accountOrPhone;
  final String avatarUrl;
}
```

---

## 7. Dummy Data Strategy

### 7.1 Principles

1. **Single source of truth** — all dummy data lives in `lib/data/datasources/`.
2. **Simulate latency** — repositories `await Future.delayed(300–800ms)` so loading states feel real.
3. **In-memory mutations** — send money updates wallet balance and appends a transaction in memory (resets on app restart).
4. **Easy swap** — repository interfaces stay identical when replacing with `ApiClient`.

### 7.2 Seed Data (initial)

| Entity | Count | Notes |
|--------|-------|-------|
| Wallets | 3 | Main ($4,250), Savings ($12,800), Business ($890) |
| Transactions | 15 | Mix of credit/debit, last 30 days |
| Recipients | 8 | Friends, merchants, utilities |
| User | 1 | Demo user for login |

### 7.3 Dummy Data Files

```
data/datasources/
├── dummy_auth_data.dart       # users list, login/register logic
├── dummy_wallet_data.dart     # wallets + balance mutations
└── dummy_transaction_data.dart # transactions list + add on send
```

### 7.4 Future API Integration

```dart
// domain/repositories/wallet_repository.dart  (unchanged)
abstract class WalletRepository {
  Future<List<Wallet>> getWallets();
  Future<Wallet> getWalletById(String id);
}

// data/repositories/wallet_repository_impl.dart
// Phase 1: reads DummyWalletData
// Phase 2: inject ApiWalletDataSource, map response → Wallet entity
```

---

## 8. State Management (Riverpod)

### Provider Map

| Provider | Type | Responsibility |
|----------|------|----------------|
| `authRepositoryProvider` | Provider | Inject auth repo |
| `authStateProvider` | StateNotifier | Login/logout/register state |
| `walletRepositoryProvider` | Provider | Inject wallet repo |
| `walletsProvider` | FutureProvider | Fetch all wallets |
| `transactionsProvider` | FutureProvider | Fetch transactions |
| `selectedWalletProvider` | StateProvider | Active wallet for send flow |
| `sendMoneyProvider` | StateNotifier | Send flow + validation |

### UI State Pattern

```dart
// Every async screen handles 3 states:
// loading → data → error (with retry)

walletsAsync.when(
  loading: () => ShimmerList(),
  error: (e, _) => ErrorWidget(onRetry: ref.invalidate),
  data: (wallets) => WalletList(wallets: wallets),
);
```

---

## 9. Routing (go_router)

### Route Table

| Path | Name | Screen | Auth required |
|------|------|--------|---------------|
| `/` | splash | SplashScreen | No |
| `/onboarding` | onboarding | OnboardingScreen | No |
| `/login` | login | LoginScreen | No |
| `/register` | register | RegisterScreen | No |
| `/forgot-password` | forgotPassword | ForgotPasswordScreen | No |
| `/home` | home | MainShell (tab 0) | Yes |
| `/wallet` | wallet | MainShell (tab 1) | Yes |
| `/transactions` | transactions | MainShell (tab 2) | Yes |
| `/profile` | profile | MainShell (tab 3) | Yes |
| `/send-money` | sendMoney | SendMoneyScreen | Yes |
| `/send-money/confirm` | confirmTransfer | ConfirmTransferScreen | Yes |
| `/send-money/success` | transferSuccess | SuccessScreen | Yes |
| `/receive-money` | receiveMoney | ReceiveMoneyScreen | Yes |

### Redirect Logic

```dart
// Pseudocode for go_router redirect
if (onSplash) return null;
if (!isLoggedIn && onProtectedRoute) return '/login';
if (isLoggedIn && onAuthRoute) return '/home';
return null;
```

---

## 10. Design System (Fintech UI)

### 10.1 Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| `primary` | `#1B5E20` | Buttons, accents (trust/growth green) |
| `primaryLight` | `#4CAF50` | Highlights |
| `secondary` | `#0D47A1` | Links, info |
| `background` | `#F5F7FA` | Screen background |
| `surface` | `#FFFFFF` | Cards |
| `textPrimary` | `#1A1A2E` | Headings |
| `textSecondary` | `#6B7280` | Captions |
| `income` | `#10B981` | Credit amounts |
| `expense` | `#EF4444` | Debit amounts |
| `warning` | `#F59E0B` | Pending status |

### 10.2 Typography

- **Font:** `Inter` (Google Fonts) — clean, fintech standard
- **Scale:** Display 32 → Title 20 → Body 16 → Caption 12

### 10.3 Component Patterns

| Component | Spec |
|-----------|------|
| **Balance card** | Gradient background, large balance, hide/show toggle |
| **Quick actions** | 4 circular buttons: Send, Receive, Top Up, More |
| **Transaction tile** | Icon avatar, title, date, amount (colored) |
| **Primary button** | Full width, 52px height, 12px radius |
| **Input field** | Outlined, 12px radius, label above |

### 10.4 Screen Layout Rules

- Horizontal padding: `20px`
- Card radius: `16px`
- Section spacing: `24px`
- Bottom nav height: `64px` + safe area

---

## 11. Screen Wireframe Overview

### Home Dashboard
```
┌──────────────────────────────┐
│  Good morning, Alex     🔔   │
├──────────────────────────────┤
│  ┌────────────────────────┐  │
│  │  Total Balance         │  │
│  │  $17,940.00      👁    │  │
│  └────────────────────────┘  │
│  [Send] [Receive] [Top Up]   │
├──────────────────────────────┤
│  Recent Transactions    See all│
│  ┌────────────────────────┐  │
│  │ 🛒 Netflix      -$15.99│  │
│  │ 💰 Salary    +$3,200  │  │
│  └────────────────────────┘  │
└──────────────────────────────┘
│ 🏠  💳  📋  👤              │
└──────────────────────────────┘
```

### Send Money
```
Step 1: Pick recipient (search + list)
Step 2: Amount + wallet selector + note
Step 3: Confirm summary
Step 4: Success animation → Home
```

---

## 12. Error Handling

| Scenario | User-facing message | Action |
|----------|---------------------|--------|
| Wrong password | "Invalid email or password" | Stay on login |
| Insufficient balance | "Insufficient funds in this wallet" | Stay on confirm |
| Network (Phase 2) | "Connection failed. Tap to retry." | Retry button |
| Empty list | "No transactions yet" | Illustration + CTA |

Use a sealed `Failure` class in `core/errors/` for typed errors.

---

## 13. Security Considerations (Even with Dummy Data)

Build good habits now:

- Never hardcode real API keys in source (use `.env` later with `flutter_dotenv`)
- Mask balance when toggled off (UI state only for now)
- Validate all form inputs client-side
- Use `SecureStorage` for tokens when APIs arrive (`flutter_secure_storage`)
- Logout clears session + invalidates all Riverpod providers

---

## 14. Step-by-Step Build Order (Learning Path)

Follow this order. Each step is one PR-sized chunk you can run and test.

### Step 0 — Foundation (you are here)
- [x] Flutter project created
- [ ] Read this `architecture.md`
- [ ] Add dependencies to `pubspec.yaml`
- [ ] Create folder structure (empty files OK)

### Step 1 — Core & Theme
- [ ] `core/constants`, `core/theme`, `core/widgets`
- [ ] `AppButton`, `AppTextField`, `BalanceCard`, `TransactionTile`
- [ ] Wire `app.dart` with light theme

**Learn:** ThemeExtension, reusable widgets, const constructors

### Step 2 — Domain + Dummy Data
- [ ] Entities in `domain/entities/`
- [ ] Repository interfaces in `domain/repositories/`
- [ ] Models + dummy datasources in `data/`
- [ ] Repository implementations with fake delay

**Learn:** Repository pattern, separation of concerns, async Dart

### Step 3 — Routing & Shell
- [ ] `go_router` setup with redirect
- [ ] `MainShell` with bottom navigation
- [ ] Splash screen

**Learn:** Declarative navigation, auth guards

### Step 4 — Auth Feature
- [ ] Login, Register, Forgot Password screens
- [ ] `authStateProvider` + SharedPreferences session
- [ ] Form validation

**Learn:** StateNotifier, form handling, persistence

### Step 5 — Onboarding
- [ ] 3-slide onboarding with PageView
- [ ] `has_seen_onboarding` flag in SharedPreferences

### Step 6 — Home Dashboard
- [ ] Balance overview (aggregate wallets)
- [ ] Quick actions row
- [ ] Recent transactions (last 5)
- [ ] Pull-to-refresh (re-fetch dummy data)

**Learn:** FutureProvider, `AsyncValue.when`, composition

### Step 7 — Wallet Screen
- [ ] List all wallets with individual balances
- [ ] Wallet detail bottom sheet

### Step 8 — Transactions
- [ ] Full list with All / Income / Expense tabs
- [ ] Transaction detail bottom sheet
- [ ] Date grouping (Today, Yesterday, Earlier)

### Step 9 — Send Money
- [ ] Recipient picker
- [ ] Amount entry + wallet selector
- [ ] Confirm screen
- [ ] Success screen + in-memory balance update

**Learn:** Multi-step flow, state across routes, business validation

### Step 10 — Receive Money
- [ ] Account details card
- [ ] Copy to clipboard
- [ ] QR placeholder widget

### Step 11 — Profile & Settings
- [ ] User info from dummy user
- [ ] Logout (clear session, go to login)
- [ ] Dark mode toggle (optional stretch)

### Step 12 — Polish
- [ ] Shimmer loading placeholders
- [ ] Empty states & error states
- [ ] Page transitions
- [ ] App icon & splash native assets

### Step 13 — API Ready (Future)
- [ ] Add `dio` + interceptors
- [ ] Create `remote/` datasources
- [ ] Feature-flag: dummy vs live data source
- [ ] JWT refresh flow

---

## 15. Dependencies to Add (Step 0)

Add these to `pubspec.yaml` when starting Step 1:

```yaml
dependencies:
  flutter_riverpod: ^2.6.1
  go_router: ^14.8.1
  shared_preferences: ^2.5.3
  google_fonts: ^6.2.1
  intl: ^0.20.2
  fl_chart: ^0.70.2
  uuid: ^4.5.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

Run:
```bash
flutter pub get
```

---

## 16. Data Flow Diagram (Full Stack View)

```mermaid
flowchart TB
    subgraph Presentation
        UI[Screens & Widgets]
        P[Riverpod Providers]
    end

    subgraph Domain
        E[Entities]
        RI[Repository Interfaces]
    end

    subgraph Data
        IMPL[Repository Impl]
        DUMMY[Dummy Data Sources]
        MODELS[Models / DTOs]
    end

    UI --> P
    P --> RI
    RI --> IMPL
    IMPL --> DUMMY
    DUMMY --> MODELS
    MODELS --> E
```

---

## 17. Testing Strategy (Lightweight for MVP)

| Type | What to test |
|------|--------------|
| **Unit** | Validators, currency formatter, dummy repo logic |
| **Widget** | `BalanceCard`, `TransactionTile` render correctly |
| **Integration** | Login flow navigates to home (optional) |

Skip heavy testing until Step 12 unless you want the practice.

---

## 18. Glossary (Learn as You Build)

| Term | Meaning |
|------|---------|
| **Entity** | Pure business object (no JSON, no Flutter) |
| **Model / DTO** | Data transfer object with serialization |
| **Repository** | Abstraction over data sources |
| **Provider** | Riverpod unit that supplies state or dependencies |
| **FutureProvider** | Auto-handles async load + cache |
| **Shell route** | Parent route that wraps tab screens |

---

## 19. Next Action

When you are ready, say:

> **"Let's start Step 1"**

We will scaffold the folder structure, add dependencies, and build the design system together — one file at a time so you can follow along.

---

*Document version: 1.0 · FinCash · Phase 1 (Dummy Data)*
