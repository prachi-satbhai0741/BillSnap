# Roadmap

This document tracks planned improvements to BillSnap across future releases. Items in each version are roughly ordered by priority.

For the current feature set, see the [README](README.md).

---

## v1.1 — Polish

These are quality-of-life improvements to the existing core feature set. All are scoped to the existing Flutter + Node.js stack with no new infrastructure required.

| Feature | Description | Difficulty |
|---|---|---|
| Recurring bill auto-reset | Bills marked with a monthly or weekly interval automatically reset to pending after the cycle completes | Medium |
| Search and filter | Filter the bill list by category, amount range, or due date | Easy |
| CSV / PDF export | Export the full bill history as a downloadable file | Medium |
| Profile management | Allow users to update their display name and change their password | Easy |

If you want to work on one of these, open an issue to claim it before starting so work is not duplicated.

---

## v2.0 — AI/ML Features

This version introduces a FastAPI sidecar service alongside the existing Node.js backend. The two services communicate internally. No changes to the Flutter app's API contract are expected.

| Feature | Description | Tech |
|---|---|---|
| Spend prediction | Predict next month's total spending based on historical patterns | scikit-learn linear regression |
| Smart categorization | Automatically suggest a category when the user types a bill title | scikit-learn text classifier trained on bill names |
| Natural language summary | Generate a plain-English monthly spend summary ("You spent 30% more on utilities this month") | Templated or LLM-assisted |
| Anomaly detection | Flag bills that are significantly higher than their historical average | Isolation Forest or Z-score |

The FastAPI sidecar will be added as a third service in `docker-compose.yml`. Existing users can opt out by not enabling it.

---

## v2.1 — Cloud and Scale

Infrastructure improvements for users who want to run BillSnap beyond a single machine.

| Feature | Description |
|---|---|
| AWS S3 storage | Switch from local disk to S3 for receipt image storage in production (`STORAGE_TYPE=s3` is already wired in `.env`) |
| Multi-device sync | Real-time sync of bill state across devices (requires WebSocket or polling layer) |
| CI/CD pipeline | GitHub Actions workflow for automated deployment to a VPS or container registry |
| Kubernetes manifests | Helm chart or raw manifests for running BillSnap on a Kubernetes cluster |

---

## Not Planned

The following are explicitly out of scope to keep the project focused:

- A web interface (Flutter Web could technically work, but the app is designed for mobile)
- Social features (sharing bills with other users, split expenses)
- Bank account integration or automatic transaction import

If you feel strongly about one of these, open a discussion issue. The roadmap is not fixed.
