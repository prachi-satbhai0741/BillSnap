# Project Structure

This document explains every folder and file in the BillSnap repository, and the reasoning behind the structure. It is intended for new contributors who want to understand where things live before making changes.

---

## Top-Level Layout

```
BillSnap/
├── lib/                          # Flutter app source code
├── backend/                      # Node.js REST API
├── docs/                         # Documentation files
├── .github/                      # GitHub-specific automation
├── .gitignore
├── CHANGELOG.md
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── ROADMAP.md
├── SECURITY.md
└── pubspec.yaml                  # Flutter dependency manifest
```

---

## Flutter Frontend — `lib/`

The Flutter app uses a **feature-first** folder structure. Each feature is self-contained with its own screens, widgets, and state. Shared code lives in `core/` and `shared/`.

```
lib/
├── main.dart                     # App entry point — initializes Riverpod and routing
│
├── features/                     # One folder per product feature
│   ├── auth/
│   │   ├── screens/              # LoginScreen, RegisterScreen
│   │   ├── widgets/              # AuthTextField, PasswordField
│   │   └── providers/            # authProvider (AsyncNotifier for login/register state)
│   │
│   ├── bills/
│   │   ├── screens/              # HomeScreen, ArchiveScreen, BillDetailScreen, AddBillScreen
│   │   ├── widgets/              # BillCard, BillForm, CategoryPieChart, ReceiptPicker
│   │   └── providers/            # billsProvider (AsyncNotifier for CRUD operations)
│   │
│   └── notifications/
│       ├── notification_service.dart   # Schedules and cancels local notifications
│       └── notification_helper.dart    # Formats notification payload from a Bill object
│
├── core/                         # Infrastructure shared across all features
│   ├── api/
│   │   ├── api_client.dart       # Dio instance with base URL and timeout config
│   │   └── auth_interceptor.dart # Attaches JWT from secure storage to every request
│   │
│   ├── models/
│   │   ├── user.dart             # User data class + fromJson/toJson
│   │   └── bill.dart             # Bill data class + fromJson/toJson + BillStatus enum
│   │
│   ├── providers/
│   │   └── auth_state_provider.dart  # Stores logged-in user; consumed by all features
│   │
│   └── constants/
│       └── app_constants.dart    # baseUrl and other compile-time constants
│
└── shared/                       # Generic UI components not tied to any feature
    ├── widgets/
    │   ├── glass_card.dart       # Glassmorphism container used across screens
    │   ├── loading_overlay.dart  # Full-screen loading indicator
    │   └── error_snackbar.dart   # Standardized error message display
    ├── theme/
    │   ├── app_theme.dart        # Light and dark ThemeData definitions
    │   └── app_colors.dart       # Color constants referenced by the theme
    └── utils/
        ├── date_formatter.dart   # Formats DateTime to human-readable strings
        └── currency_formatter.dart
```

### Why feature-first?

Feature-first (also called vertical slicing) groups all code for one feature together rather than grouping by type (all screens in one folder, all models in another). This means when you work on bills, you only need to look inside `features/bills/`. It scales better than type-first organization as the app grows.

---

## Node.js Backend — `backend/`

The backend uses a layered architecture: **routes → controllers → services**. Each layer has a single responsibility.

```
backend/
├── src/
│   ├── index.js                  # Express app setup — middleware, route registration, error handler
│   │
│   ├── routes/
│   │   ├── auth.routes.js        # POST /auth/register, POST /auth/login
│   │   └── bills.routes.js       # All /bills/* endpoints
│   │
│   ├── controllers/
│   │   ├── auth.controller.js    # Parses request, calls auth service, sends response
│   │   └── bills.controller.js   # Parses request, calls bills service, sends response
│   │
│   ├── services/
│   │   ├── auth.service.js       # Password hashing, JWT creation, user lookup
│   │   └── bills.service.js      # Bill CRUD, archiving, receipt URL management
│   │
│   ├── middleware/
│   │   ├── auth.middleware.js    # Verifies JWT, attaches user to req.user
│   │   ├── validate.middleware.js # Joi/Zod schema validation for request bodies
│   │   └── error.middleware.js   # Catches all errors and formats the standard error response
│   │
│   └── utils/
│       ├── logger.js             # Winston logger — writes to console in dev, file in production
│       └── upload.js             # Multer config — file type validation, size limit, storage path
│
├── prisma/
│   ├── schema.prisma             # Database models (User, Bill), enums, indexes
│   └── migrations/               # Auto-generated migration files — do not edit manually
│
├── tests/
│   ├── auth.test.js              # Integration tests for register and login
│   └── bills.test.js             # Integration tests for bill CRUD and archive
│
├── .env.example                  # Template for required environment variables
├── Dockerfile                    # Multi-stage Docker image for the API server
└── package.json
```

### Why controllers and services separately?

Controllers are thin — they only deal with HTTP: reading `req.body`, calling a service, and writing `res.json(...)`. They have no business logic.

Services contain all the real logic: querying the database, applying rules, returning data. They do not know anything about HTTP.

This separation makes services easy to test without spinning up an HTTP server, and makes it easy to swap the API layer (e.g. add GraphQL) without rewriting business logic.

---

## GitHub Automation — `.github/`

```
.github/
├── ISSUE_TEMPLATE/
│   ├── bug_report.md             # Structured form for reporting bugs
│   ├── feature_request.md        # Structured form for suggesting features
│   └── documentation.md          # Structured form for reporting doc issues
│
├── PULL_REQUEST_TEMPLATE.md      # Default PR description template
│
└── workflows/
    └── ci.yml                    # Runs on every push and PR to main
                                  # — spins up Postgres, runs backend tests
                                  # — runs flutter analyze and flutter test
```

---

## Documentation — `docs/`

```
docs/
├── API.md                        # Full endpoint reference with request/response examples
└── PROJECT_STRUCTURE.md          # This file
```

---

## Root Configuration Files

| File | Purpose |
|---|---|
| `.gitignore` | Excludes build artifacts, `.env` files, `node_modules/`, and IDE configs from version control |
| `pubspec.yaml` | Flutter dependencies and asset declarations |
| `LICENSE` | MIT license |
| `README.md` | Project overview, setup guide, and API summary |
| `CONTRIBUTING.md` | Full guide for contributors — environment setup, branch naming, PR process |
| `CODE_OF_CONDUCT.md` | Community behavior standards |
| `SECURITY.md` | How to report security vulnerabilities |
| `CHANGELOG.md` | Version history following Keep a Changelog format |
| `ROADMAP.md` | Planned features for v1.1, v2.0, and v2.1 |
