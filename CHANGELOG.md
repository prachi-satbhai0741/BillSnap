# Changelog

All notable changes to BillSnap are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/). This project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

### Planned for v1.1
- Recurring bill auto-reset (monthly and weekly cycles)
- Bill search and filter by category
- Export bills as CSV or PDF
- Profile management screen

---

## [1.0.0] — 2024

### Added
- JWT-based authentication (register and login)
- Bill creation, editing, and deletion with category support
- Archive system — mark a bill as paid to move it out of the active list
- Receipt photo attachment per bill (uploaded via Multer, stored locally)
- Local push notifications scheduled 24 hours before each due date
- Pie chart visualization of spending by category using `fl_chart`
- Dark mode with glassmorphism-inspired UI components
- Node.js + Express REST API backend
- PostgreSQL 16 database with Prisma ORM
- Docker Compose setup — single command to start the full backend stack
- Prisma schema with `User` and `Bill` models, cascade deletes, and indexes
- Health check endpoint at `GET /health`
- GitHub Actions CI workflow for backend tests and Flutter tests

---

## How to Read This File

Each release section lists changes under one or more of these labels:

- **Added** — new features
- **Changed** — changes to existing functionality
- **Deprecated** — features that will be removed in a future release
- **Removed** — features removed in this release
- **Fixed** — bug fixes
- **Security** — security-related fixes or improvements
