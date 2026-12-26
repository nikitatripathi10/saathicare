# SaathiCare — Simple Guide to How This Project Works

> Read this guide in 5 minutes and you will be able to explain **every single part** of SaathiCare clearly to hackathon judges!

## 1. What Problem Are We Solving?
Many families live in a different city (or country) from their elderly parents. When a parent has to visit a hospital alone, it is stressful — finding the right counter, waiting in queues, understanding directions, and not knowing what is happening.

**SaathiCare** is a hospital companion care platform designed for families living away from their parents:
- **Family** creates a visit request and gets a **unique, hard-to-guess tracking code**.
- **Companion** sees only the hospital, visit time, and assistance needed (never the booking code, patient name, or note) and accepts the request.
- **Family** tracks the visit live step by step: `Requested → Accepted → Reached → In queue → With doctor → Done`.

## 2. Why This Tech Stack?
| Tool | Plain-English Role |
|---|---|
| **Flutter Web 3.50** | Builds the screens users click in the browser (works on both phones and laptops from one codebase). |
| **Serverpod 4.2 (Dart backend)** | Our "brain" on the internet that checks inputs, saves bookings, blocks double-accepting, and pushes live updates. |
| **PostgreSQL** | Our database — the structured notebook where bookings stay saved even if the server restarts. |
| **Serverpod Cloud (`scloud`)** | Hosts our backend, database, and Flutter Web app together under one live HTTPS link (zero CORS headaches!). |
| **Git & GitHub** | Saves snapshots of our code safely (without passwords/secrets!) so judges can inspect it. |

*Bonus reason judges love this:* Both frontend and backend are written in **Dart**, so Serverpod automatically shares the exact same data models and functions between them — fewer bugs and faster development.

## 3. How Our Backend Is Designed

### A. Data Models (`.spy.yaml` files)
Instead of writing repetitive JSON parsing by hand, we describe our data in tiny YAML files and run `serverpod generate`:
- **`Booking`** *(database table `booking`)*: stores everything — unique `code`, `patientFirstName`, `hospital`, `visitAt`, `helpNeeded`, optional `note`, `helperName`, `status`, and a **timestamp for every single step** (`createdAt`, `acceptedAt`, `reachedAt`, `inQueueAt`, `withDoctorAt`, `doneAt`, `updatedAt`).
- **`BookingStatus`** *(enum)*: the 6 steps in strict order: `requested → accepted → reached → inQueue → withDoctor → done`.
- **`OpenBooking`** *(privacy-safe view)*: sent to the Helper Dashboard. It literally does **not** have `code`, `patientFirstName`, or `note` fields — so privacy is enforced by the server itself, not just hidden on screen!
- **`HelperJob`** *(privacy-safe helper view)*: returned to a helper after accepting/advancing a visit — still never exposes the booking code, patient name, or note.
- **`BookingException`** *(friendly error)*: returns clear messages (`validation_error`, `not_found`, `already_accepted`, `invalid_transition`) instead of raw crashes.

### B. Hard-to-Guess Booking Codes
- Generated with `Random.secure()` (cryptographically strong randomness, not `Random()`).
- Format: **`SC-7K4M-9P2X`** using 32 unambiguous characters (no `0/O/1/I` confusion).
- Total combinations: $32^8 \approx 1.1\text{ trillion}$ possibilities — easy to copy, impossible to guess!
- Protected by a **UNIQUE database index** on `code`, plus automatic retry if a duplicate ever happened.

### C. Strict Status Rules (No Skipping!)
Every helper update goes through strict validation on the server:
- A booking must be `requested` before `accept()`.
- Once `accepted`, it can ONLY move one step forward: `accepted → reached → inQueue → withDoctor → done`.
- Skipping steps, going backwards, or advancing past `done` is rejected by the server.

### D. Blocking Double-Accepting (Concurrency Safety)
What if two helpers click **Accept** at the exact same millisecond?
We use an **atomic compare-and-swap update** inside a database transaction:
> "Update this booking to `accepted` **ONLY IF** its status is still `requested`."

PostgreSQL executes that condition safely so **only the first helper wins** — the second helper immediately gets a friendly message: *"This visit was already accepted by another helper."*

### E. Live Updates (Streaming + Smart Fallback)
- **Primary:** Serverpod's built-in **WebSocket streaming** (`MessageCentral`). When a booking is created, accepted, or advanced, the server broadcasts the update immediately to listening browsers.
- **Fallback:** If a browser/network blocks or drops WebSockets, the Flutter app automatically refreshes every **5 seconds**, and switches the badge from **`Live updates`** to **`Auto-refresh (5s)`**.

## 4. How Our Flutter Web UI Works
We built **5 polished, responsive screens** in calm teal, crisp white, and soft coral using Material 3 and `Plus Jakarta Sans`:
1. **Home Screen** — Gradient hero (*"Your parents don't have to go alone"*), animated floating live-tracking preview card that cycles through visit milestones, trust metrics strip, hover-lift companion service cards, 3-step *How it works*, and a Companion Dashboard callout banner.
2. **Booking Form** — Validated form with quick-select hospitals, assistance chips, date/time pickers, and clear privacy reassurance.
3. **Booking Confirmed Screen** — Elastic animated checkmark badge, generated `SC-XXXX-XXXX` code with morphing **Copy code → Copied!** feedback, privacy protection note, visit summary, and **Track this visit live**.
4. **Track Visit Screen** — Animated horizontal progress bar (`Step X of 6`), pulsing 6-step vertical timeline with exact timestamps, companion badge, and a connection pill (`Live updates` / `Auto-refresh (5s)`).
5. **Companion Dashboard** — Displays the **Privacy shield** notice, companion name input, hover-lift open request cards (ONLY hospital, time, and assistance needed!), active visit progress bar, and one clear next-step button after accepting.

Every screen handles **loading, empty, error, and success** states smoothly across both phones and laptops, with staggered fade-slide reveals and smooth page transitions.

## 5. Top Questions Judges Might Ask (With Short, Strong Answers!)

**Q1: Why didn't you just hide the booking code in the Flutter UI?**
> "Because anyone could open browser DevTools and inspect the network response! Instead, we enforce privacy at the API layer using two separate DTOs: `OpenBooking` and `HelperJob` literally don't contain `code`, `patientFirstName`, or `note`."

**Q2: What happens if two helpers click Accept at the exact same time?**
> "We run a conditional update inside a database transaction (`WHERE id = ? AND status = 'requested'`). Only the first update affects a row; the second sees zero rows updated and returns a friendly `already_accepted` error."

**Q3: How do live updates work, and what if WebSockets fail?**
> "We use Serverpod's `MessageCentral` streaming endpoints (`watchBooking` and `watchOpenBookings`) for instant push updates. If a stream errors or disconnects, the Flutter client automatically falls back to polling every 5 seconds and shows the user an `Auto-refresh (5s)` badge."

**Q4: Why is there no login or payment?**
> "This hackathon build intentionally focuses on validating the core booking, privacy, and live tracking workflow safely using dummy data only — no real patient details, payments, maps, or medical records. For production, we'd add Serverpod Auth for helpers, role-based access, verified companion IDs, and SMS/WhatsApp alerts."

**Q5: How do you test your code?**
> "We have 13 automated backend tests (7 unit tests for code format, validation, and transitions + 6 Serverpod integration tests verifying database persistence, privacy projection, double-accept blocking, and strict status order) plus a Flutter widget test and static analysis (`No issues found!`)."

**Q6: How is the frontend connected to the backend in production?**
> "Serverpod's built-in `FlutterRoute` serves the compiled Flutter Web app directly from the same server as the API — so everything deploys cleanly as one Serverpod Cloud project with zero CORS issues."

## 6. How We Keep Secrets Safe
- `config/passwords.yaml`, `.env*`, `.scloud/`, `.serverpod/`, and keys are all listed in `.gitignore` **before** our first commit.
- Production secrets are managed directly by Serverpod Cloud, never stored in GitHub.

## 7. Progress Tracker
- [x] Checked laptop environment (Windows 11, Git & VS Code already installed)
- [x] Installed Flutter 3.50.4 (on `D:\src\flutter`), GitHub CLI, `serverpod_cli` 4.2.0, `serverpod_cloud_cli` 1.7.0
- [x] Created fresh Serverpod full-stack project & hardened `.gitignore`
- [x] Built backend models, privacy DTOs, validation, atomic accept/advance, streaming & `bookings` DB migration
- [x] Passed 13/13 backend tests & `dart analyze` (`No issues found!`)
- [x] Built all 5 responsive Flutter Web screens (`flutter analyze` -> `No issues found!`)
- [x] Run final Flutter widget test & commit working app
- [x] Push to GitHub public repo `saathicare` (https://github.com/nikitatripathi10/saathicare)
- [x] Create, link & deploy live to Serverpod Cloud `saathicare-nikita` (https://saathicare-nikita.serverpod.space/)
- [x] Verify live HTTPS API & web app end-to-end (privacy shield, double-accept block, skip block, timestamps)
- [x] Two-window & live HTTPS API verification complete
- [x] Polished real-service UI redesign with animations redeployed to Serverpod Cloud & pushed to GitHub!
