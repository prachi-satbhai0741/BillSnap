# Local Setup Guide

This guide walks through setting up BillSnap on your local machine from scratch. It assumes no prior experience with Flutter or Docker.

---

## Table of Contents

- [Prerequisites](#prerequisites)
- [Clone the Repository](#clone-the-repository)
- [Backend Setup](#backend-setup)
- [Flutter Setup](#flutter-setup)
- [Running on Different Devices](#running-on-different-devices)
- [Stopping and Restarting](#stopping-and-restarting)
- [Troubleshooting](#troubleshooting)

---

## Prerequisites

You need to install these tools before starting. Each link goes to the official installation guide.

| Tool | Why it is needed | Installation |
|---|---|---|
| Git | Download the source code | [git-scm.com](https://git-scm.com) |
| Docker Desktop | Runs the backend and database | [docs.docker.com/get-docker](https://docs.docker.com/get-docker/) |
| Flutter SDK 3.x | Builds and runs the mobile app | [flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install) |
| Android Studio or Xcode | Provides an emulator or simulator | Installed as part of Flutter setup |

To check that Flutter is installed correctly, run:

```bash
flutter doctor
```

This command diagnoses your environment and tells you if anything is missing. Fix any issues it reports before continuing.

---

## Clone the Repository

```bash
git clone https://github.com/prachi-satbhai0741/BillSnap.git
cd BillSnap
```

This downloads the entire project to a folder called `BillSnap` on your computer.

---

## Backend Setup

The backend consists of a Node.js API server and a PostgreSQL database. Docker manages both so you do not need to install PostgreSQL separately.

### Step 1 — Create your environment file

```bash
cd backend
cp .env.example .env
```

Open `.env` in a text editor and review the values. For local development, the defaults work without changes. You only need to set a real `JWT_SECRET` — replace the placeholder with any long random string.

### Step 2 — Start the backend

```bash
docker compose up -d
```

The `-d` flag runs the containers in the background. Docker will download the PostgreSQL image on the first run, which takes a minute.

### Step 3 — Apply the database schema

This creates the tables that the API needs. Run this once on the first setup, and again whenever new migration files are added.

```bash
docker compose exec api npx prisma migrate deploy
```

### Step 4 — Confirm the API is running

```bash
curl http://localhost:3000/health
```

You should see:

```json
{ "status": "ok", "uptime": "...", "environment": "development" }
```

If you see a connection error, wait a few seconds and try again — the containers may still be starting.

---

## Flutter Setup

### Step 1 — Install dependencies

```bash
cd ..           # back to the project root (BillSnap/)
flutter pub get
```

### Step 2 — Set the backend URL

Open `lib/core/constants/app_constants.dart`. The value you need depends on how you are running the app.

```dart
class AppConstants {
  static const String baseUrl = 'http://10.0.2.2:3000/api/v1';
}
```

See the [Running on Different Devices](#running-on-different-devices) section for which URL to use.

### Step 3 — Start an emulator or connect a device

To list available emulators:

```bash
flutter emulators
```

To launch one:

```bash
flutter emulators --launch <emulator-id>
```

Or open Android Studio / Xcode and start a virtual device from there.

### Step 4 — Run the app

```bash
flutter run
```

Flutter will build the app and install it on your device or emulator. The first build takes longer — subsequent builds are faster.

---

## Running on Different Devices

The `baseUrl` in `app_constants.dart` needs to match how your device reaches the backend running on your computer.

| Setup | URL to use |
|---|---|
| Android Emulator | `http://10.0.2.2:3000/api/v1` |
| iOS Simulator | `http://localhost:3000/api/v1` |
| Physical Android or iOS device | `http://<your-machine-ip>:3000/api/v1` |

To find your machine's local IP address:
- macOS: `ipconfig getifaddr en0`
- Linux: `ip addr show` and look for the `inet` value on your network interface
- Windows: `ipconfig` and look for IPv4 Address

Your phone and computer must be on the same Wi-Fi network for a physical device to reach localhost.

---

## Stopping and Restarting

To stop the backend containers:

```bash
cd backend
docker compose down
```

To start them again later:

```bash
docker compose up -d
```

Your data is preserved between restarts because PostgreSQL uses a named Docker volume.

To wipe all data and start fresh (useful during development):

```bash
docker compose down -v     # -v removes the volume
docker compose up -d
docker compose exec api npx prisma migrate deploy
```

---

## Troubleshooting

**`flutter doctor` reports Android toolchain issues**

Install the Android SDK command-line tools. Android Studio > SDK Manager > SDK Tools > Android SDK Command-line Tools. Then run `flutter doctor --android-licenses` and accept all licenses.

**`docker compose up` fails with "port already in use"**

Something else is using port 3000 or 5432. To find and stop it:

```bash
# On macOS/Linux
lsof -i :3000
kill <PID>
```

Or change the port mapping in `docker-compose.yml` (e.g. `"3001:3000"`) and update `baseUrl` accordingly.

**The app shows "Connection refused" or "Network error"**

The most common causes:
- The backend containers are not running. Run `docker compose ps` to check.
- The `baseUrl` in `app_constants.dart` is wrong for your setup. See the table above.
- On a physical device, your phone and computer are on different networks.

**`prisma migrate deploy` fails with "relation does not exist"**

The database container may not have fully started yet. Wait 5–10 seconds and retry.

**`flutter run` fails with "No devices found"**

Make sure an emulator is running or a device is connected and recognized by `flutter devices`.
