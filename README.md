<h1 align="center">
  <img src="assets/icons/app_icon.png" width="120" alt="BillSnap Logo"><br>
  BillSnap
</h1>

<p align="center">
  <strong>A premium, modern bill tracking application built with Flutter & Supabase.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white" alt="Supabase">
  <img src="https://img.shields.io/badge/Riverpod-000000?style=for-the-badge&logo=dart&logoColor=white" alt="Riverpod">
</p>

---

## 📖 What is BillSnap?

BillSnap is a cross-platform mobile application designed to help users take control of their recurring expenses. It features an intuitive, glassmorphism-inspired UI that clearly separates upcoming payments, tracks historical expenses, and provides beautiful local push notifications so you never miss a due date.

## 🚀 Key Features

* **Visual Categorization:** Immediately understand where your money is going via interactive pie charts powered by `fl_chart`.
* **Smart Organization:** The Home Screen intelligently isolates pending bills while completed transactions are safely stored in the Archive.
* **Photo Attachments:** Snap photos of physical receipts and attach them securely to your digital ledger via **Supabase Storage**.
* **Local Notifications:** Set-and-forget logic that automatically alerts your device 24 hours before a payment is due, even if the app is closed.
* **Beautiful Native UI:** Smooth list animations using `flutter_animate`, adaptive Dark Mode, and premium visual components.

## 🛠 Tech Stack

* **Framework:** [Flutter](https://flutter.dev/) (Multi-platform capable)
* **State Management:** [Riverpod](https://riverpod.dev/) (`AsyncNotifier` pattern)
* **Backend as a Service:** [Supabase](https://supabase.com/) (PostgreSQL & Object Storage)
* **Visuals:** `fl_chart` for data rendering, `flutter_animate` for UI stagger effects.

## ⚙️ Getting Started

### Prerequisites
* Flutter SDK (3.x +)
* A [Supabase](https://supabase.com/) Project

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_GITHUB_USERNAME/BillSnap.git
   cd BillSnap
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Database Configuration**
   - Head over to your Supabase project's SQL Editor.
   - You must run the SQL structures to create the tables, buckets, and Row Level Security (RLS) policies.
   - *Example scripts for table generation are located in your local project tracker.*

4. **Environment Setup**
   - Open `lib/utils/constants.dart`.
   - Replace the placeholders with your actual Supabase Project URL and Anon Key.
   ```dart
   class AppConstants {
     static const String supabaseUrl = 'https://your-project.supabase.co';
     static const String supabaseAnonKey = 'eyJh...';
   }
   ```

5. **Run the App**
   ```bash
   flutter run
   ```

## 🔐 Security Note
This project utilizes **Row Level Security (RLS)** in Supabase. A user can only fetch, insert, update, or delete bills that contain their specific `user_id`. Image bucket access relies on authenticated tokens.

---
*Developed by Prachi*
