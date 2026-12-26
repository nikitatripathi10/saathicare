# SaathiCare

**Your parents don't have to go alone.**

SaathiCare is a full-stack hospital companion booking and live visit-tracking prototype inspired by China's *peizhen* services. Built for families living away from elderly parents, it lets a family request a companion, receive a private hard-to-guess tracking code, and follow every step of the hospital visit live — while keeping the helper dashboard strictly privacy-shielded.

> **Prototype notice:** Do not enter real patient or medical details. Dummy data only. No logins, payments, maps, or medical records.

## Live Demo
- **Live URL (Serverpod Cloud):** https://saathicare-nikita.serverpod.space/
- **API URL:** https://saathicare-nikita.api.serverpod.space/
- **GitHub Repository:** https://github.com/nikitatripathi10/saathicare

## Screenshots
*(Add screenshots after final deploy: Home, Booking Form, Success / Copy Code, Live Track Timeline, Helper Dashboard, and Serverpod Cloud green deploy status.)*

| Home | Live Tracking | Helper Dashboard |
|---|---|---|
| *(add screenshot)* | *(add screenshot)* | *(add screenshot)* |

## Problem
Millions of adult children live in a different city from their parents. When a parent goes to a hospital alone, families struggle with two anxieties:
1. Finding someone trustworthy to help navigate registration, queues, and labs.
2. Not knowing what is happening during the visit without constantly calling the patient or waiting hours in worry.

## Key Features
- **Instant Booking (No Friction):** Families submit a dummy visit request (first name, hospital, date/time, help needed, optional non-medical note) with quick-select chips and strict validation.
- **Unforgeable Private Tracking Code:** Generates an unambiguous `SC-XXXX-XXXX` code using `Random.secure()` (~1.1 trillion combinations) backed by a PostgreSQL unique index.
- **Privacy Shield at the API Boundary:** The Helper Dashboard endpoint (`listOpen`) returns `OpenBooking` — it literally does not include `code`, `patientFirstName`, or `note`. Helpers only see hospital, visit time, and help needed.
- **Strict Step-by-Step Status Lifecycle:**
  `Requested → Accepted → Reached → In queue → With doctor → Done`
  Skipping steps, moving backwards, or advancing past `Done` is rejected by the server.
- **Atomic Double-Accept Protection:** Uses a conditional database update (`WHERE id = ? AND status = 'requested'`) inside a transaction so two helpers clicking **Accept** simultaneously can never double-claim a booking.
- **Real-Time Live Updates + 5s Fallback:** Uses Serverpod WebSocket streaming (`MessageCentral`) to push updates instantly, and automatically falls back to 5-second auto-refresh if a stream drops.
- **Warm, Responsive UI:** Calm teal, white, and soft coral design built for both phones and laptops, with loading, empty, error, and success states on every screen.

## Tech Stack
- **Frontend:** Flutter Web 3.50 (Dart 3.14, Material 3, `google_fonts` Plus Jakarta Sans)
- **Backend:** Serverpod 4.2 (typed endpoints, serializable `.spy.yaml` models & exceptions, `MessageCentral` streaming, built-in `FlutterRoute` static web hosting)
- **Database:** PostgreSQL (embedded PostgreSQL locally — no Docker required; managed PostgreSQL on Serverpod Cloud)
- **Hosting:** Serverpod Cloud (`scloud`)
- **Tests:** `serverpod_test` integration tests + pure Dart unit tests + Flutter widget test

## Architecture at a Glance
```
Browser (Phone / Laptop)
   │
   ├── Flutter Web App (served by Serverpod's FlutterRoute at /)
   │      ├── Home Screen
   │      ├── Booking Form
   │      ├── Success (Copy Code)
   │      ├── Live Track Visit (Stream + 5s fallback)
   │      └── Helper Dashboard (Privacy-shielded)
   │
   ▼  Typed Dart RPC + WebSocket Stream
Serverpod 4.2 Server (BookingEndpoint)
   ├── Validation & Random.secure() code generator
   ├── Atomic compare-and-swap accept & forward-only advance
   ├── Privacy-safe DTO projections (OpenBooking / HelperJob)
   └── MessageCentral live broadcast channels
   │
   ▼
PostgreSQL (`booking` table + unique code index + status/visit index)
```

## Run Locally
Prerequisites: Flutter 3.44+ (web enabled), Dart 3.12+, `serverpod_cli` 4.2+.

```bash
# 1. Start from the server folder
cd saathicare_server

# 2. Run automated backend tests (13 tests)
dart test

# 3. Build Flutter Web into saathicare_server/web/app
serverpod run flutter_build

# 4. Run the server locally (automatically manages embedded PostgreSQL!)
dart run bin/main.dart --apply-migrations
```

Open `http://localhost:8082` in two browser windows — use one as the **Family** and one as the **Helper Dashboard** to watch live updates!

## Run Flutter Tests
```bash
cd saathicare_flutter
flutter analyze
flutter test
```

## Safety & Security Notes
- `config/passwords.yaml`, `.env*`, keys, `.scloud/`, and `.serverpod/` are excluded in `.gitignore`.
- No secrets are committed to this repository.
- Prototype only: no logins, payments, maps, or medical records.

## Plain-English Project Guide
See [PROJECT_GUIDE.md](./PROJECT_GUIDE.md) for a beginner-friendly walkthrough of how every part works.

