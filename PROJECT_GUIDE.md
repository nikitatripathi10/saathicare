# SaathiCare — Simple Guide to How This Project Works

> This guide grows as we build **SaathiCare** so you can explain every piece clearly in your hackathon demo and Q&A.

## 1. What Problem Are We Solving?
Many families live in a different city (or country) from their elderly parents. When a parent has to visit a hospital alone, it is stressful — finding the right counter, waiting in queues, understanding directions, and not knowing what is happening.

**SaathiCare** is inspired by China's *peizhen* (hospital companion) services:
- **Family** creates a visit request and gets a **unique, hard-to-guess tracking code**.
- **Helper** sees only the hospital, visit time, and help needed (never the booking code or patient's personal details) and accepts the request.
- **Family** tracks the visit live step by step: `Requested → Accepted → Reached → In queue → With doctor → Done`.

## 2. Why This Tech Stack?
| Tool | Plain-English Role |
|---|---|
| **Flutter Web** | Builds the screens users click in the browser (works on both phones and laptops from one codebase). |
| **Serverpod (Dart backend)** | Our "brain" on the internet that checks inputs, saves bookings, blocks double-accepting, and pushes live updates. |
| **PostgreSQL** | Our database — the structured notebook where bookings stay saved even if the server restarts. |
| **Serverpod Cloud (`scloud`)** | Hosts both our backend, database, and Flutter Web app online with one live link. |
| **Git & GitHub** | Saves snapshots of our code safely (without passwords/secrets!) so judges can inspect it. |

*Bonus reason judges love this:* Both frontend and backend are written in **Dart**, so Serverpod automatically shares the exact same data models and functions between them — fewer bugs and faster development.

## 3. Safety & Prototype Boundaries
- No logins, payments, maps, or medical records.
- Dummy data only, with a clear **"Prototype: do not enter real details"** banner on every screen.
- Privacy by design: the Helper Dashboard never exposes booking codes.

## 4. What We Are Building Step by Step
- [x] Checked laptop environment (Windows 11, Git & VS Code already installed)
- [ ] Install Flutter, GitHub CLI, `serverpod_cli`, `serverpod_cloud_cli`
- [ ] Create fresh Serverpod project & push to GitHub (with `.gitignore` protecting secrets!)
- [ ] First deploy to Serverpod Cloud (`saathicare-nikita`)
- [ ] Build database model, validation, status machine, live streaming & tests
- [ ] Build responsive Flutter Web UI (Home, Book, Success, Track, Helper Dashboard)
- [ ] Test end-to-end with two browser windows & deploy final app
- [ ] README, pitch, demo script, LinkedIn post & submission

---
*Section notes below will be added automatically as we complete each stage.*

