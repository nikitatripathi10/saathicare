# SaathiCare

**Your parents don't have to go alone.**

SaathiCare is a full-stack hospital companion booking and live visit-tracking platform designed for families living away from their elderly parents. Families can request a hospital companion, receive a private hard-to-guess tracking code, and follow every step of the hospital visit live — while the Companion Dashboard stays strictly privacy-shielded.

## Live Demo
- **Live Web App:** https://saathicare-nikita.serverpod.space/
- **API Server:** https://saathicare-nikita.api.serverpod.space/
- **GitHub Repository:** https://github.com/nikitatripathi10/saathicare

## Problem
Many adult children live in a different city from their parents. When a parent visits a hospital alone, families worry about two things:
1. Ensuring someone attentive helps navigate registration, queues, diagnostics, and checkout.
2. Knowing what is happening throughout the visit without constantly calling or waiting anxiously.

## Key Features
- **Fast Companion Booking:** Families submit a visit request with patient first name, hospital, date/time, assistance needed, and an optional meeting note using quick-select chips and full validation.
- **Private Tracking Code:** Generates an unambiguous `SC-XXXX-XXXX` code using `Random.secure()` (~1.1 trillion combinations) backed by a PostgreSQL unique index.
- **Privacy Shield at the API Boundary:** Companion-facing endpoints (`listOpen`, `getHelperJob`, `accept`, `advance`) return `OpenBooking` / `HelperJob` DTOs — booking codes, patient first names, and family notes are stripped on the server.
- **Strict Step-by-Step Progress:**
  `Requested → Accepted → Reached → In queue → With doctor → Done`
  Skipping steps, moving backwards, or advancing past `Done` is rejected server-side.
- **Atomic Double-Accept Protection:** Conditional database updates (`WHERE id = ? AND status = 'requested'`) inside a transaction ensure two companions clicking **Accept** simultaneously can never double-claim a visit.
- **Real-Time Live Updates + Fallback:** Uses Serverpod WebSocket streaming (`MessageCentral`) for instant push updates, automatically falling back to 5-second auto-refresh if a stream disconnects.
- **Polished Responsive UI & Motion:** Calm teal, crisp white, and soft coral design built for phones and laptops, with an animated live-tracking hero preview, trust metrics strip, hover-lift service cards, elastic checkmark feedback, animated progress bars, and pulsing active timeline indicators.

## Tech Stack
- **Frontend:** Flutter Web 3.50 (Dart 3.14, Material 3, `google_fonts` Plus Jakarta Sans)
- **Backend:** Serverpod 4.2 (typed endpoints, `.spy.yaml` models & exceptions, `MessageCentral` streaming, built-in `FlutterRoute` static web hosting)
- **Database:** PostgreSQL (embedded PostgreSQL locally; managed PostgreSQL on Serverpod Cloud)
- **Cloud Hosting:** Serverpod Cloud (`scloud`)
- **Testing:** `serverpod_test` integration tests + Dart unit tests + Flutter widget test

## Architecture
```
Browser (Phone / Laptop)
   │
   ├── Flutter Web App (served by Serverpod FlutterRoute at /)
   │      ├── Home (Animated live preview, trust stats, services, 3-step flow)
   │      ├── Booking Form (Validation + quick-select chips)
   │      ├── Booking Confirmed (Elastic checkmark + copy private code)
   │      ├── Live Visit Tracker (Progress bar, animated timeline, stream + 5s fallback)
   │      └── Companion Dashboard (Privacy-shielded dispatch & step updates)
   │
   ▼  Typed Dart RPC + WebSocket Stream
Serverpod 4.2 Server (BookingEndpoint)
   ├── Input validation & Random.secure() code generator
   ├── Atomic compare-and-swap accept & strict forward-only advance
   ├── Privacy-safe DTO projections (OpenBooking / HelperJob)
   └── MessageCentral live broadcast channels
   │
   ▼
PostgreSQL (`booking` table + unique code index + status/visit index)
```

## Run Locally
Prerequisites: Flutter 3.44+ (web enabled), Dart 3.12+, `serverpod_cli` 4.2+.

```bash
# 1. Server directory
cd saathicare_server

# 2. Run backend unit & integration tests (13 tests)
dart test

# 3. Build Flutter Web into saathicare_server/web/app
serverpod run flutter_build

# 4. Run locally (embedded PostgreSQL starts automatically)
dart run bin/main.dart --apply-migrations
```

Open `http://localhost:8082` in two browser windows to test Family booking/tracking alongside the Companion Dashboard.

## Run Flutter Checks
```bash
cd saathicare_flutter
flutter analyze
flutter test
```

## Security
- `config/passwords.yaml`, `.env*`, keys, `.scloud/`, and `.serverpod/` are excluded in `.gitignore` and `.scloudignore`.
- No secrets are committed to this repository.

## Project Walkthrough
See [PROJECT_GUIDE.md](./PROJECT_GUIDE.md) for a plain-English explanation of how the app works and answers to common technical questions.
