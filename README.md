<div align="center">

<img src="assets/icons/app_icon.png" alt="BillSnap Logo" width="120" height="120" />

# BillSnap

**A cross-platform bill reminder and expense tracking application.**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Node.js](https://img.shields.io/badge/Node.js-20.x-339933?style=flat-square&logo=node.js&logoColor=white)](https://nodejs.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?style=flat-square&logo=postgresql&logoColor=white)](https://postgresql.org)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=flat-square&logo=docker&logoColor=white)](https://docker.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](CONTRIBUTING.md)

</div>

---

## Overview

BillSnap is a cross-platform mobile application that helps users manage recurring expenses. It provides a glassmorphism-inspired UI that separates upcoming payments from completed ones, schedules local push notifications 24 hours before every due date, and supports receipt photo attachments for each bill.

The backend is a custom REST API built with Node.js, Express, and PostgreSQL — designed to be self-hosted via Docker and extensible toward AI/ML features such as spend prediction and smart categorization.

> Built as a portfolio project by [@prachi-satbhai0741](https://github.com/prachi-satbhai0741). Contributions, issues, and feature suggestions are welcome.

---

## Features

| Feature | Description |
|---|---|
| Visual Categorization | Interactive pie charts show a breakdown of spending by category |
| Smart Archive | Pending bills on home screen; completed payments moved to a separate archive |
| Photo Receipts | Photograph physical receipts and attach them to any bill entry |
| Local Notifications | Device alerts scheduled 24 hours before a payment is due |
| Dark Mode | Adaptive dark and light theming with glassmorphism UI components |
| JWT Authentication | Stateless auth — every user can only access their own data |
| Docker Ready | Entire backend stack starts with a single `docker compose up` |

---

## Tech Stack

**Frontend** — Flutter 3.x, Riverpod, Dio, fl_chart, flutter_animate, flutter_local_notifications

**Backend** — Node.js 20, Express, PostgreSQL 16, Prisma ORM, JWT + bcrypt, Multer, Docker

---

## Quick Start

```bash
# 1. Clone
git clone https://github.com/prachi-satbhai0741/BillSnap.git
cd BillSnap

# 2. Start backend
cd backend
cp .env.example .env
docker compose up -d
docker compose exec api npx prisma migrate deploy

# 3. Run the app
cd ..
flutter pub get
flutter run
```

For a full walkthrough including device-specific configuration and troubleshooting, see [docs/SETUP.md](docs/SETUP.md).

---

## Documentation

| Document | Description |
|---|---|
| [docs/SETUP.md](docs/SETUP.md) | Full local setup guide, beginner-friendly |
| [docs/API.md](docs/API.md) | Complete API reference with request/response examples |
| [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md) | Annotated breakdown of every folder and file |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute — setup, branches, commits, PR process |
| [ROADMAP.md](ROADMAP.md) | Planned features for v1.1, v2.0 (AI/ML), and v2.1 (Cloud) |
| [CHANGELOG.md](CHANGELOG.md) | Version history |
| [SECURITY.md](SECURITY.md) | How to report vulnerabilities |

---

## Contributing

Contributions of all kinds are welcome — bug fixes, features, documentation, and design feedback. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

To find a good starting point, browse [good first issues](https://github.com/prachi-satbhai0741/BillSnap/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22).

---

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for details.

---

<div align="center">
Built by <a href="https://github.com/prachi-satbhai0741">Prachi Satbhai</a>
</div>
