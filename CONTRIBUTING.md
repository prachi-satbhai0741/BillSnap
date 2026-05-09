# Contributing to BillSnap

Thank you for your interest in contributing. This document explains everything you need to get started — even if this is your first open source contribution.

---

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Ways to Contribute](#ways-to-contribute)
- [Setting Up Your Development Environment](#setting-up-your-development-environment)
- [Project Structure Overview](#project-structure-overview)
- [Branch Naming Conventions](#branch-naming-conventions)
- [Commit Message Format](#commit-message-format)
- [Opening a Pull Request](#opening-a-pull-request)
- [Coding Standards](#coding-standards)
- [Reporting Bugs](#reporting-bugs)
- [Suggesting Features](#suggesting-features)
- [First-Time Contributors](#first-time-contributors)

---

## Code of Conduct

This project follows a simple rule: be respectful. Harassment, discrimination, or dismissive behavior toward contributors of any background will not be tolerated. If you experience or witness a problem, open an issue or reach out to the maintainer directly.

---

## Ways to Contribute

You do not need to write code to contribute. Here are some ways to help:

- Fix a bug or implement a feature from the [issues list](https://github.com/prachi-satbhai0741/BillSnap/issues)
- Improve documentation or fix typos in the README or docs folder
- Review open pull requests and leave constructive feedback
- Report a bug you found while using the app
- Suggest a feature or improvement by opening an issue

---

## Setting Up Your Development Environment

### 1. Fork and Clone

Fork the repository from GitHub, then clone your fork:

```bash
git clone https://github.com/YOUR_USERNAME/BillSnap.git
cd BillSnap
```

Add the original repository as an upstream remote so you can pull in future changes:

```bash
git remote add upstream https://github.com/prachi-satbhai0741/BillSnap.git
```

### 2. Set Up the Backend

```bash
cd backend
cp .env.example .env          # fill in your local values
docker compose up -d          # start the API and database
docker compose exec api npx prisma migrate deploy   # apply the schema
```

Confirm the server is running:

```bash
curl http://localhost:3000/health
```

### 3. Set Up the Flutter App

```bash
cd ..                    # back to project root
flutter pub get          # install Dart dependencies
flutter run              # run on your device or emulator
```

If you are on Android emulator, the base URL in `lib/core/constants/app_constants.dart` should be `http://10.0.2.2:3000/api/v1`. For a physical device, use your machine's local IP address.

### 4. Verify Everything Works

Run the backend tests:

```bash
cd backend
npm test
```

Run Flutter tests:

```bash
flutter test
```

---

## Project Structure Overview

```
BillSnap/
├── lib/                  # Flutter app source
│   ├── features/         # One folder per feature (auth, bills, notifications)
│   ├── core/             # Shared API client, models, providers
│   └── shared/           # Reusable widgets, theme constants
├── backend/
│   ├── src/
│   │   ├── routes/       # Express routes
│   │   ├── controllers/  # Request handlers (thin layer)
│   │   ├── services/     # Business logic (where most code lives)
│   │   └── middleware/   # Auth, validation, error handling
│   └── prisma/           # Database schema and migration files
├── docs/                 # API reference and project structure docs
└── .github/              # Issue templates, PR template, CI workflow
```

For a fully annotated breakdown, see [`docs/PROJECT_STRUCTURE.md`](PROJECT_STRUCTURE.md).

---

## Branch Naming Conventions

Always create a new branch from `main` for your change. Use one of these prefixes:

| Prefix | When to use |
|---|---|
| `feat/` | Adding a new feature |
| `fix/` | Fixing a bug |
| `docs/` | Documentation changes only |
| `refactor/` | Code cleanup with no behavior change |
| `test/` | Adding or fixing tests |
| `chore/` | Dependency updates, config changes |

Examples:

```
feat/recurring-bills
fix/notification-not-firing-on-ios
docs/improve-api-reference
```

---

## Commit Message Format

This project follows [Conventional Commits](https://www.conventionalcommits.org/). The format is:

```
<type>(<scope>): <short description>
```

The `scope` is optional but encouraged — it names the part of the codebase you changed.

Good examples:

```
feat(bills): add recurring bill auto-reset logic
fix(auth): handle expired JWT tokens gracefully
docs(readme): update Android emulator setup instructions
refactor(services): extract bill validation into helper function
```

Keep the description short (under 72 characters) and written in the present tense ("add" not "added").

---

## Opening a Pull Request

1. Make sure your branch is up to date with `main`:

```bash
git fetch upstream
git rebase upstream/main
```

2. Push your branch to your fork:

```bash
git push origin feat/your-feature-name
```

3. Open a pull request on GitHub from your fork to `prachi-satbhai0741/BillSnap`.

4. Fill in the pull request template. Include:
   - What the change does and why
   - Screenshots or screen recordings if the UI changed
   - How you tested it

5. Wait for a review. If changes are requested, push new commits to the same branch — the PR updates automatically.

For non-trivial changes (anything that touches core architecture, adds a new dependency, or significantly changes behavior), please open an issue first to discuss the approach before writing code.

---

## Coding Standards

### Flutter / Dart

- Follow [Dart's official style guide](https://dart.dev/guides/language/effective-dart/style)
- Use `AsyncNotifier` from Riverpod for all state management — do not mix patterns
- Keep widgets small and composable. If a widget exceeds ~100 lines, consider splitting it
- Name files in `snake_case` and classes in `PascalCase`
- Avoid hardcoded colors or strings — use the constants and theme defined in `lib/shared/`

### Node.js / Express

- Follow the controller → service → repository pattern already in use. Keep controllers thin — business logic belongs in services
- Use `async/await` throughout; avoid raw Promise chains
- All routes must go through the auth middleware unless explicitly public
- Validate all incoming request data before it reaches the service layer
- Return consistent error shapes using the existing error handler in `src/middleware/`

### General

- Do not commit `.env` files or any secrets
- Do not add dependencies without a clear reason — mention it in the PR description
- Write tests for new backend services when possible

---

## Reporting Bugs

Open an issue using the **Bug Report** template. Include:

- What you expected to happen
- What actually happened
- Steps to reproduce (be specific)
- Your environment: OS, Flutter version, Node.js version, device/emulator

The more detail you provide, the faster the issue can be resolved.

---

## Suggesting Features

Open an issue using the **Feature Request** template. Describe:

- The problem you are trying to solve
- Your proposed solution
- Any alternatives you considered

Features planned for v1.1 and v2.0 are listed in the [README Roadmap](../README.md#roadmap). If you want to work on one of those, comment on the relevant issue to claim it before starting.

---

## First-Time Contributors

If this is your first open source contribution, welcome. Here is a simple path forward:

1. Browse [good first issues](https://github.com/prachi-satbhai0741/BillSnap/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) — these are intentionally scoped to be approachable
2. Comment on the issue to let others know you are working on it
3. Follow the setup steps above
4. Make your change, write a clear commit message, and open a PR
5. Do not worry if the first review asks for changes — that is normal and expected

If you get stuck at any step, leave a comment on the issue and someone will help.
