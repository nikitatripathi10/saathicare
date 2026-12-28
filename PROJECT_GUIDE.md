# SaathiCare — Simple Guide to How This Project Works

> Read this guide in 5 minutes and you can explain **every single feature and technical decision** of SaathiCare clearly to hackathon judges!

## 1. What Problem Does SaathiCare Solve?
Many families live in a different city from their elderly parents. Sending a parent alone for a hospital visit, bank paperwork, grocery run, or airport trip creates anxiety on both sides — finding counters, waiting in queues, and not knowing what is happening.

**SaathiCare** is an all-in-one **Family Companion Care Platform** covering **6 everyday categories**:
1. **Hospital Visit** — OPD registration, queues, wheelchair & labs
2. **Bank & Errands** — passbook updates, pension KYC, branch queues
3. **Medicine & Groceries** — prescriptions, essentials, doorstep delivery
4. **Airport & Station** — terminal meetups, luggage & gate escorts
5. **Home & Tech Help** — smartphones, video calls, Wi-Fi & bills
6. **Wellness Check-in** — friendly home visits, walks & routine checks

Every category adapts its form suggestions, colors, icons, and **6-step timeline labels** automatically!

## 2. How the 3 Real-World Portals Work Together
Inspired by modern SaaS dashboards like **Kite Admin Dashboard** (`ColorlibHQ/kite-flutter-admin-dashboard`) and **Flutter Responsive Admin Panel** (`abuanwar072/Flutter-Responsive-Admin-Panel-or-Dashboard`), SaathiCare uses a crisp **persistent sidebar** (and mobile drawer) uniting **one backend + one PostgreSQL database** across 3 portals:

- **Family Portal** (`Overview`, `Book Companion`, `Live Tracker`, `Care Network`)
  - Books any of the 6 categories with **Standard** or **Priority** urgency.
  - Receives a private tracking code (`SC-7K4M-9P2X`).
  - Follows live WebSocket updates, ETA, Care Log messages, raises **SOS alerts**, cancels open visits, and submits **1–5 star ratings**.
- **Companion Desk** (privacy-shielded)
  - Filters open requests by category (Priority sorted first!).
  - Never receives booking codes, first names, or private notes — enforced at the API DTO layer (`OpenBooking` / `HelperJob`).
  - Accepts atomically, updates steps strictly one by one, shares **quick ETA (10–45 min)**, and posts live Care Log notes.
- **Operations Admin Console**
  - Live streaming **KPI bento cards** (total, active, completed, avg rating, companions).
  - Active **SOS alert banner** with one-click **Resolve**.
  - Animated **Visits by Category bar chart**.
  - **Masked All-Visits Monitor** (`SC-••••-XXXX`) with filters & cancel control.
  - **Companion Verification Queue** — Approve or Revoke applicants live!

## 3. Database Tables (PostgreSQL + Serverpod 4.2)
| Table | What It Stores |
|---|---|
| `booking` | Full booking record, category, urgency, unique code, ETA, timestamps, SOS state, cancellation info, star rating & review |
| `visit_update` | Chronological Care Log messages (system milestones, companion updates, family notes, admin actions) |
| `companion` | Verified & pending companion profiles (city, specialty, languages, bio, completed visits, rating sum/count) |

All schema changes are tracked cleanly via **Serverpod migrations** (`20261226134402388-bookings` and `20261228103820179-platform-v2`).

## 4. Top Engineering Highlights (For Judge Q&A!)

**Q1: How do you protect privacy between families and companions?**
> "We don't just hide fields in the UI — we use separate Serverpod DTOs (`OpenBooking` and `HelperJob`) that physically omit `code`, `patientFirstName`, and `note`. Even the Admin Console masks codes as `SC-••••-XXXX`."

**Q2: How do you prevent double-accepting or skipping steps?**
> "Both `accept()` and `advance()` use conditional `updateWhere` queries inside `session.db.transaction` — PostgreSQL atomically updates the row only if it is still in the exact expected previous status."

**Q3: How do live updates work across all 3 portals?**
> "Serverpod `MessageCentral` streams 4 dedicated channels: `watchBooking(code)`, `watchVisitUpdates(code)`, `watchOpenBookings()`, and `watchOverview()`. If a browser drops WebSockets, Flutter automatically falls back to 5-second polling."

**Q4: How did you make ratings update companion profiles automatically?**
> "When a family submits a 1–5 star rating via `rateVisit()`, the backend verifies the visit is `done`, blocks duplicate ratings, and increments `ratingSum` and `ratingCount` on the matching `companion` row."

**Q5: How do you verify reliability?**
> "We have 14 automated backend tests (8 unit tests + 6 Serverpod PostgreSQL integration tests covering bookings, category filtering, privacy shields, double-accept blocking, ETA, Care Log, SOS alerts/resolution, cancellations, ratings, and companion approvals) plus a responsive Flutter widget test for laptop and phone layouts."

**Q6: How is this deployed?**
> "Serverpod's `FlutterRoute` serves the compiled Flutter Web app directly from the same server as the API — deployed together as a single Serverpod Cloud project (`saathicare-nikita`) with managed PostgreSQL and zero CORS overhead."

## 5. How to Demo SaathiCare in 90 Seconds
1. Open **https://saathicare-nikita.serverpod.space/** in **two side-by-side windows** (Window 1 = Family, Window 2 = Companion Desk).
2. On Window 1, book a **Priority** *Hospital Visit* (or *Bank & Errands* / *Airport & Station*!). Copy the code and open **Live Tracker**.
3. On Window 2, filter by category → notice Priority is at the top and NO code/name is shown → **Accept visit**, set **ETA 15 min**, post a Care Log note, and advance steps.
4. On Window 1, watch the timeline, ETA, and Care Log stream live! Try **SOS alert**, then switch to **Admin Console** to see the red SOS badge, live bar chart, and **Resolve** it + approve pending companion **Ananya Sen**!
5. Mark the visit **Done** and leave a **5-star rating** — watch the Admin Avg Rating & Care Network stats update live!
