# BizAI

An AI-powered business operating system for Pakistani small shops.

This workspace implements the Phase 1 product blueprint as a **working product**:

- Owner authentication and business isolation
- POS / billing with cash, Easypaisa, JazzCash, bank, and udhaar
- Inventory ledger (never silently overwritten)
- Customers, suppliers, purchases, expenses
- Profit that is **not** “sales” — revenue − COGS − expenses
- Reports and CSV exports from live books
- Noor, a business AI that answers only from verified database facts
- Voice input where the browser supports it

## Why web, not Flutter, in this environment

The Phase 1 spec targets Flutter + Node + MySQL. This sandbox has **no Flutter SDK**, **no MySQL server**, and ~2 GB RAM — not enough to install Flutter and build an APK.

So the same information architecture, design system, API map, and accounting rules are implemented as:

```
web/        React (Manrope, orange/yellow brand, custom components)
backend/    Express + better-sqlite3 (MySQL-compatible schema)
```

Production can swap SQLite for MySQL with the same tables. Flutter can sit on the same `/api/v1` contract later.

## Demo shop

A full Faisalabad kiryana is seeded on first boot:

| | |
|---|---|
| Shop | Malik General Store, Katchery Bazaar |
| Email | `malik@bizai.pk` |
| Password | `Malik@123` |
| Assistant | Noor |

~40 days of real sales, purchases, expenses, and udhaar are generated so dashboards, reports, and AI questions are not empty.

## Run

```bash
cd backend && npm install && npm start
# in another terminal
cd web && npm install && npm run dev
```

API: `http://localhost:8080/api/v1/health`  
App (Vite): `http://localhost:5173`

Or build the UI and let Express serve it:

```bash
cd web && npm run build
cd ../backend && npm start
```

## Ask Noor

Examples that hit real queries, never invented amounts:

- Aaj ki sale kitni hui?
- Aaj ka munafa?
- Ali ka udhaar kitna hai?
- Coke ka stock kitna hai?
- Kaunse items ka stock kam hai?
- Sab se zyada kya bika?

Create/update actions always ask for confirmation first.

Add a `GEMINI_API_KEY` in `backend/.env` if you want the model to polish wording. Without a key, answers still use the same verified facts.

## Design

Tokens follow the Phase 1 system: orange `#F97316` / `#EA580C` for actions and AI, yellow for secondary accent, slate neutrals, 4px spacing, 12px cards, 48px touch targets. Preview at `/design-system`.
