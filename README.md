# SaathiCare

**Your parents don't have to go alone.**

SaathiCare is a full-stack **multi-category family companion care platform** built with **Flutter Web**, **Serverpod 4.2**, **PostgreSQL**, and **Serverpod Cloud**. Families living away from elderly parents can book trusted companions not only for hospital visits, but also for bank & government errands, medicine & grocery runs, airport/station escorts, home & tech help, and wellness check-ins — all tracked live across three dedicated portals.

## Live Demo
- **Live Web App:** https://saathicare-nikita.serverpod.space/
- **API Server:** https://saathicare-nikita.api.serverpod.space/
- **GitHub Repository:** https://github.com/nikitatripathi10/saathicare

## UI Design Inspiration
The warm ivory editorial aesthetic (`#FAF9F5` + deep botanical teal + terracotta coral + `Fraunces` serif headlines), interactive live phone preview, service duration tiles, human stories, persistent desktop sidebar, mobile drawer, and crisp bento KPI cards draw inspiration from:
- Consumer care leaders: **Papa.com**, **Oscar Health**, **Summer Health**, and **Carbon Health**
- Open-source Flutter dashboards: [ColorlibHQ/kite-flutter-admin-dashboard](https://github.com/ColorlibHQ/kite-flutter-admin-dashboard) and [abuanwar072/Flutter-Responsive-Admin-Panel-or-Dashboard](https://github.com/abuanwar072/Flutter-Responsive-Admin-Panel-or-Dashboard)

## What's Inside (6 Categories × 3 Portals)

### 6 Everyday Care Categories
- **Hospital Visit** — OPD registration, queues, wheelchair support, and lab guidance
- **Bank & Errands** — Passbook updates, pension KYC, forms, and branch queues
- **Medicine & Groceries** — Prescription pickup, monthly essentials, and doorstep drop
- **Airport & Station** — Terminal meetups, luggage help, and gate escorts
- **Home & Tech Help** — Smartphones, video calls, Wi-Fi help, and online bills
- **Wellness Check-in** — Friendly home visits, evening walks, and routine checks

Every category adapts its form suggestions, accent colors, icon badges, and **6-step milestone labels** automatically!

### Dedicated Role Portals
1. **Family Portal**
   - **Overview** — Bento hero, cycling live-tracker preview card, KPI tiles, service grid, and quick-jump search (`SC-XXXX-XXXX` or portal jump).
   - **Book Companion** — Category selector, Standard vs **Priority** urgency, quick-select location & assistance chips, date/time pickers, and private note.
   - **Booking Confirmed** — Elastic animated checkmark, unique `SC-XXXX-XXXX` tracking code (`Random.secure()` + PostgreSQL unique index), morphing **Copy code → Copied!** button.
   - **Live Visit Tracker** — WebSocket live stream (+ 5s auto-refresh fallback), animated progress bar, category-aware 6-step timeline with timestamps, live **ETA badge**, shared **Care Log feed + Family check-in messages**, **SOS Emergency Alert**, **Cancel Visit**, and **1–5 Star Rating & Review** after completion.
   - **Care Network** — Browse verified companions (ratings, cities, languages, completed visits) and submit a **Become a Companion** application.
2. **Companion Desk (Privacy-Shielded)**
   - Category filter chips with **Priority-first sorting**.
   - Strict API-layer privacy shield: `OpenBooking` and `HelperJob` never contain booking codes, first names, or private notes.
   - Atomic compare-and-swap accept (blocks double-accepting), strict forward-only step updates, **quick ETA chips (10–45 min)**, live **Care Log composer**, and **SOS Alert visibility**.
3. **Operations Admin Console**
   - Live streaming **KPI bento grid** (Total, Active, Completed, Avg Rating, Verified & Pending Companions).
   - Active **SOS Alerts panel** with one-click **Resolve**.
   - Animated **Visits by Category bar chart**.
   - **Masked All-Visits Monitor** (`SC-••••-XXXX`) with status filters & cancel action.
   - **Companion Verification Queue** — Approve or Revoke companion profiles live in PostgreSQL.

## Tech Stack
- **Frontend:** Flutter Web 3.50 (Dart 3.14, Material 3, `google_fonts` Plus Jakarta Sans)
- **Backend:** Serverpod 4.2 (typed `.spy.yaml` models/exceptions, `BookingEndpoint`, `CompanionEndpoint`, `AdminEndpoint`, `MessageCentral` multi-channel streaming, `FlutterRoute` static hosting)
- **Database:** PostgreSQL (`booking`, `visit_update`, and `companion` tables with additive migrations)
- **Cloud Hosting:** Serverpod Cloud (`scloud`)
- **Testing:** `serverpod_test` integration tests + unit tests + responsive Flutter widget test

## Architecture
```
Browser (Phone / Laptop) — Persistent Sidebar + Mobile Drawer
   ├── Family Portal (Overview • Book • Confirmed • Live Tracker • Care Network)
   ├── Companion Desk (Privacy-shielded open jobs • Active visit • ETA • Care Log)
   └── Admin Console (Live KPIs • SOS Monitor • Category Chart • Approvals • Masked Visits)
             │
             ▼  Typed Dart RPC + Multi-Channel WebSocket Streams
Serverpod 4.2 Server
   ├── BookingEndpoint    (validate, unique code, atomic accept/advance, ETA, Care Log, SOS, ratings, cancel)
   ├── CompanionEndpoint  (verified directory, applications, admin verify/revoke, startup seeding)
   └── AdminEndpoint      (live KPI snapshot, category breakdown, masked summaries, watchOverview stream)
             │
             ▼
PostgreSQL (booking • visit_update • companion)
```

## Run Locally
```bash
# 1. Server directory
cd saathicare_server

# 2. Run automated backend tests (14 tests)
dart test

# 3. Build Flutter Web into saathicare_server/web/app
serverpod run flutter_build

# 4. Run locally with migrations (embedded PostgreSQL starts automatically)
dart run bin/main.dart --apply-migrations
```

## Security
- `config/passwords.yaml`, `.env*`, keys, `.scloud/`, and `.serverpod/` are excluded in `.gitignore` and `.scloudignore`.
- No secrets are committed to this repository.

## Plain-English Project Guide
See [PROJECT_GUIDE.md](./PROJECT_GUIDE.md) for a beginner-friendly walkthrough and top judge Q&As.
