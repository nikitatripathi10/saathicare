# SaathiCare — Hackathon Submission Kit

## 1. Short Pitch (30 seconds)
> "When you live in a different city from your elderly parents, a simple hospital visit becomes terrifying — navigating counters, queues, and labs alone while you wait by your phone. **SaathiCare**, inspired by China's *peizhen* hospital companion services, lets families book a helper in 30 seconds, get a private hard-to-guess tracking code, and follow the visit **live** from *Requested* to *Done* — while enforcing privacy at the API layer so helpers never see booking codes or personal details. Built end-to-end in Dart with Flutter Web, Serverpod 4, PostgreSQL, and Serverpod Cloud."

---

## 2. 2-Minute Demo Script (Show, Don't Just Tell!)

**Setup before recording/presenting:**
- Open the live URL side by side in **two browser windows**:
  - **Left window:** Family (Home screen)
  - **Right window:** Helper Dashboard (already open)

**0:00 – 0:20 | The Hook**
- Point to the headline: *"Your parents don't have to go alone."*
- Say: *"Inspired by China's peizhen services, SaathiCare connects families living away with hospital companions — without logins, clutter, or privacy leaks."*
- Point briefly to the amber banner: *"Strictly a dummy-data prototype — no real medical records, payments, or logins."*

**0:20 – 0:45 | Book as Family (Left window)**
- Click **Book a helper**.
- Click **Fill dummy sample** chip (saves typing!).
- Click **Confirm booking request**.
- Point to the generated **`SC-XXXX-XXXX`** code and click **Copy code**.
- Click **Track this visit live**.

**0:45 – 1:05 | Privacy Shield & Real-Time Pop-In (Right window)**
- Point to the **Right window (Helper Dashboard)**: the new visit appeared **live** without refreshing!
- Highlight the **Privacy shield**: *"Notice the helper only sees hospital, time, and help needed — never the booking code, patient name, or note. We enforce that at the API DTO level (`OpenBooking`), not just in the UI."*

**1:05 – 1:35 | Live Updates & Strict Status Machine (Both windows)**
- Click **Accept visit** on the right → watch the **left window** flip instantly to **Accepted** with helper name *Priya* and the exact timestamp!
- Click **Mark as Reached → Mark as In queue → Mark as With doctor → Mark as Done**.
- Call out: *"The server uses atomic compare-and-swap updates so two helpers can't double-accept the same visit, and no step can be skipped or reversed. Every step stamps PostgreSQL with an exact time."*

**1:35 – 1:55 | Reliability & Engineering Depth**
- Mention:
  - *"13 automated backend tests covering validation, unique codes, privacy projection, double-accept blocking, and strict transitions."*
  - *"WebSocket streaming with automatic 5-second polling fallback."*
  - *"Single Dart stack — Flutter Web + Serverpod 4 + PostgreSQL deployed together on Serverpod Cloud."*

**1:55 – 2:00 | Close**
- *"SaathiCare turns anxious hospital waits into calm, live peace of mind. Thank you!"*

---

## 3. LinkedIn Post Draft
*(Replace `<LIVE_URL>` and `<GITHUB_URL>` right before posting!)*

> When you live away from your parents, even a routine hospital visit can feel stressful for both sides.
>
> Inspired by China's *peizhen* (hospital companion) services, I built **SaathiCare** solo for the Serverpod Hackathon — taking it from an empty setup to a live deployed full-stack app in one day!
>
> What it does:
> • Families request a hospital companion and get a private, hard-to-guess tracking code (`SC-XXXX-XXXX`)
> • Helpers see ONLY hospital, time, and help needed — booking codes, names, and notes are stripped at the API boundary
> • Atomic PostgreSQL updates block double-accepting and enforce strict step-by-step progress (`Requested → Accepted → Reached → In queue → With doctor → Done`)
> • Live updates stream instantly via Serverpod `MessageCentral` (with automatic 5-second fallback polling)
>
> Stack: **Flutter Web + Serverpod 4 + PostgreSQL + Serverpod Cloud** (100% Dart end-to-end!)
>
> Live demo: https://saathicare-nikita.serverpod.space/
> Source code: https://github.com/nikitatripathi10/saathicare
>
> *(Note: Prototype using dummy data only — no logins, payments, maps, or medical records.)*
>
> #Flutter #Serverpod #Dart #Hackathon #HealthTech #BuildInPublic

---

## 4. Final Submission Checklist
- [x] `gh auth login --web` completed & public repo `saathicare` created
- [x] Voucher redeemed / account ready & `scloud auth login` completed
- [x] Serverpod Cloud project `saathicare-nikita` created, linked, and deployed
- [x] Live deployment succeeded (**1/1 ready — Running**)
- [x] Live HTTPS API & web smoke test passed (create, privacy shield, double-accept block, skip block, full lifecycle, all timestamps)
- [ ] Screenshot taken of the green deployment status in Serverpod Cloud Console
- [ ] Live URL tested on **both laptop (two windows)** AND **phone**
- [x] Secret scan passed (`config/passwords.yaml` never committed!)
- [x] Final code pushed to GitHub (`main`)
- [x] Live URL & GitHub URL added to `README.md` and LinkedIn post
- [ ] Screenshots added to `README.md`
- [ ] Submission form submitted before the hackathon cutoff!

