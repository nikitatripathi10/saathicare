# SaathiCare — Hackathon Submission Kit

## 1. Short Pitch (30 seconds)
> "When you live in a different city from your elderly parents, a simple hospital visit becomes stressful — navigating counters, queues, and labs alone while you wait by your phone. **SaathiCare** lets families book a hospital companion in seconds, get a private hard-to-guess tracking code, and follow the visit **live** from *Requested* to *Done* — while enforcing privacy at the API layer so companions never see booking codes or personal details. Built end-to-end in Dart with Flutter Web, Serverpod 4, PostgreSQL, and Serverpod Cloud."

---

## 2. 2-Minute Demo Script

**Setup before recording/presenting:**
- Open the live URL side by side in **two browser windows**:
  - **Left window:** Family (Home screen)
  - **Right window:** Companion Dashboard

**0:00 – 0:20 | The Hook**
- Show the hero: *"Your parents don't have to go alone."* and the animated live visit tracker preview card.
- Say: *"SaathiCare connects families living away with hospital companions, giving real-time peace of mind without compromising privacy."*

**0:20 – 0:45 | Book as Family (Left window)**
- Click **Book a helper**, enter a name, tap a hospital chip, pick assistance needed, and click **Confirm booking request**.
- Point to the animated checkmark and generated **`SC-XXXX-XXXX`** code. Click **Copy code** (notice it morphs to **Copied!**).
- Click **Track this visit live**.

**0:45 – 1:05 | Privacy Shield & Real-Time Pop-In (Right window)**
- Point to the **Right window (Companion Dashboard)**: the request appeared **live** without refreshing!
- Highlight the **Privacy shield**: *"Companions see only hospital, visit time, and assistance needed — never the booking code, patient name, or private note. That's enforced at the API DTO level (`OpenBooking`), not just in the UI."*

**1:05 – 1:35 | Live Updates & Strict Status Machine (Both windows)**
- Click **Accept visit** on the right → watch the **left window** update instantly to **Accepted** with companion name and exact timestamp!
- Advance step by step: **Reached → In queue → With doctor → Done**.
- Point to the animated progress bar and glowing active milestone ring: *"Atomic PostgreSQL updates prevent double-accepting, and no step can be skipped or reversed."*

**1:35 – 1:55 | Engineering Highlights**
- *"13 automated backend tests covering validation, unique codes, privacy projection, double-accept blocking, and strict transitions."*
- *"Serverpod `MessageCentral` WebSocket streaming with automatic 5-second fallback polling."*
- *"100% Dart full-stack — Flutter Web + Serverpod 4 + PostgreSQL deployed together on Serverpod Cloud."*

**1:55 – 2:00 | Close**
- *"SaathiCare turns anxious hospital waits into calm, live peace of mind. Thank you!"*

---

## 3. LinkedIn Post Draft

> When you live away from your parents, even a routine hospital visit can feel stressful for both sides.
>
> I built **SaathiCare** solo for the Serverpod Hackathon — taking it from an empty setup to a live deployed full-stack hospital companion platform in one day!
>
> What it does:
> • Families book a hospital companion and get a private, hard-to-guess tracking code (`SC-XXXX-XXXX`)
> • Companions see ONLY hospital, time, and assistance needed — booking codes, names, and notes are stripped at the API boundary
> • Atomic PostgreSQL updates block double-accepting and enforce strict step-by-step progress (`Requested → Accepted → Reached → In queue → With doctor → Done`)
> • Live updates stream instantly via Serverpod `MessageCentral` (with automatic 5-second fallback polling)
>
> Stack: **Flutter Web + Serverpod 4 + PostgreSQL + Serverpod Cloud** (100% Dart end-to-end!)
>
> Live demo: https://saathicare-nikita.serverpod.space/
> Source code: https://github.com/nikitatripathi10/saathicare
>
> #Flutter #Serverpod #Dart #Hackathon #HealthTech #BuildInPublic

---

## 4. Final Submission Checklist
- [x] Public GitHub repo `saathicare` created & pushed
- [x] Serverpod Cloud project `saathicare-nikita` created, linked & deployed (**1/1 ready — Running**)
- [x] Polished real-service UI with animations rebuilt & deployed
- [x] Automated backend tests (13/13) & Flutter widget test (laptop + phone) passing
- [x] Secret scan passed (`config/passwords.yaml` never committed!)
- [x] Live URL & GitHub URL added to `README.md` and LinkedIn post
- [ ] Screenshot green deployment status in Serverpod Cloud Console
- [ ] Verify live URL in two browser windows & on phone
- [ ] Submit hackathon form before cutoff!
