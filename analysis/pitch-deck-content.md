# Pitch Deck Content & Grounding Guide — found-it (`FI`)

**Project:** Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities  
**Team:** 404 Not Found  
**Period:** 2627S1 (2026-08-10 to 2026-12-21)  
**Editable Deck:** `found-it-specs/analysis/Pitch Deck.pptx`

---

## Typography & Baseline Design Standard

- **Primary Font (Sans-Serif):** `Segoe UI`
- **Secondary Font (Serif):** `Georgia`
- **Slide Aspect Ratio:** 16:9 Widescreen (`12192000 × 6858000` EMU)
- **Type Scale (strictly compliant with LE 3):**
  - **Slide Title:** `40 pt` bold (`32–40 pt`)
  - **Tagline:** `22 pt` (`18–24 pt`)
  - **Section Headings / Card Titles:** `24–28 pt` bold (`24–32 pt`)
  - **Body & Key Points:** `18–20 pt` (`18–24 pt`, never below `18 pt`)
  - **Footnotes / Source Attribution:** `10–11 pt` (`10–12 pt`)

---

## Seven-Slide Content & Speaker Notes (Required Order)

### Slide 1 — Project Name, Tagline, and Team Contact
- **Title (`40 pt bold`):** `found-it (FI)`
- **Tagline (`22 pt`):** Privacy-First Crowdsourced Lost-and-Found & Hyperlocal Sightings for Campus and Local Communities
- **Key Points (`18–20 pt`):**
  - **Team:** 404 Not Found
  - **Platforms:** Web (`React` + `TypeScript`) & Android (`Kotlin`) mediated by `found-it-api` + `Supabase PostgreSQL`
  - **Contact:** `asismonarch@gmail.com`
  - **Repository:** `https://github.com/mrAsis1/found-it-specs`
- **Speaker Notes:** Introduce `found-it` (`FI`) by team 404 Not Found—a privacy-by-design web and Android platform that replaces messy social-media posts and manual lost-and-found logbooks with structured, auto-expiring local recovery.

---

### Slide 2 — Problem
- **Heading (`28 pt bold`):** Why Lost-and-Found Fails Today
- **Large Key Points (`18–20 pt`):**
  - **Buried & Stale Feeds:** Manual campus desks and social media groups lack category/zone structure and expiration cleanup.
  - **98.8% Mobile Users at Risk:** Philippine internet users connect overwhelmingly via cellphones (DICT & PSA, 2025), yet social uploads leak unstripped EXIF GPS metadata and exact coordinates (Gouert & Tsoutsos, 2022; Nguyen, 2026).
  - **Bounties & Karma Backfire:** Monetary rewards crowd out intrinsic civic honesty (Frey & Jegen, 2001) and public leaderboards induce manipulation (Arora & Razavian, 2021).
  - **RA 10173 Compliance Gap:** Informal channels lack retention limits, self-erasure, and explicit opt-in consent.
- **Footnote (`10–11 pt`):** Sources: DICT & PSA (2025); Gouert & Tsoutsos (2022); Nguyen (2026); Frey & Jegen (2001); Arora & Razavian (2021); RA 10173 (2012).
- **Speaker Notes:** Emphasize three concrete pain points: buried posts without expiry, stalking/doxxing risks from raw GPS and EXIF leaks on mobile uploads, and why paying cash bounties or showing public karma undermines community trust.

---

### Slide 3 — Solution & Competitive Advantage
- **Heading (`28 pt bold`):** `found-it`: Privacy & Integrity by Design
- **Large Key Points (`18–20 pt`):**
  - **Approximate Zone Pins + EXIF Stripping:** Server-side snapping (~100 m–250 m zones) and automatic EXIF removal protect user privacy.
  - **Auto-Expiring & Zero Trails:** 24h Sighting / 14d Lost & Found TTLs (30d hard ceiling) plus `reporter_uuid` detachment prevent movement tracking.
  - **Non-Financial Trust:** `"Still There"` confirmations, hidden verification prompts / safe drop-off desks, 3-flag auto-quarantine, and hidden 3-strike moderation (zero bounties or public karma).
  - **RA 10173 Compliance Center:** Dedicated web self-erasure, retention visibility, default-OFF data-resale consent, and $k \ge 5$ analytics.
- **Visual Graphic:** Embedded System Architecture Diagram (`found-it-web`, `found-it-android`, `found-it-api`, `Supabase`, `Google Sign-In`).
- **Speaker Notes:** Highlight our competitive edge: unlike social groups or hardware tags, `found-it` enforces privacy at the API and PostgreSQL trigger layers—no direct client-to-DB mutations, no cash bait, and built-in RA 10173 compliance.

---

### Slide 4 — Market Opportunity
- **Heading (`28 pt bold`):** Market Opportunity & Pilot-to-Scale Footprint
- **Large Key Points (`18–20 pt`):**
  - **98.8% Mobile-First Reach:** Philippine internet access is overwhelmingly cellphone-based (DICT & PSA, 2025), backed by Free Public Wi-Fi (RA 10929) and E-Governance (RA 12254).
  - **Proven Civic Cooperation:** Cross-country field studies show high intrinsic return rates (Cohn et al., 2019), reinforced by Filipino *bayanihan* networks (Gascon et al., 2023) and e-waste reduction (Golpeo et al., 2025).
  - **Serviceable Obtainable Market (SOM — Pilot Y1–Y3):** `5` Campus & LGU lost-and-found desks (`PHP 1,500/mo` each), anchored on `4` baseline VSU campus zones (`4` desk setups/yr).
  - **Scaled SOM (Y4–Y10):** `18` Campus & LGU desks (`PHP 324,000/yr`) plus `2` multi-campus / municipal white-label licenses (`PHP 240,000/yr` in Y5–Y10).
- **Footnote (`10–11 pt`):** Sources: Approved Feasibility Analysis; DICT & PSA (2025); Cohn et al. (2019); Gascon et al. (2023); Golpeo et al. (2025); RA 10929; RA 12254. *(Note: National TAM/SAM headcount figures are flagged as unverified/omitted.)*
- **Speaker Notes:** Present the grounded SOM directly from the Feasibility Analysis—starting with 4 VSU zones and 5 pilot campus/LGU desks in Years 1–3, scaling to 18 desks in Years 4–10 and 2 multi-campus/municipal licenses by Year 5.

---

### Slide 5 — Business Model
- **Heading (`28 pt bold`):** Sustainable B2B & Sponsorship Model
- **Large Key Points (`18–20 pt`):**
  - **Free Community Access:** Zero fees or bounties for students and residents; data resale excluded from active streams (explicit opt-in defaults OFF).
  - **4 Institutional Revenue Streams:** Campus/LGU desks (`PHP 90,000/yr` pilot → `PHP 324,000/yr` scaled), zone onboarding (`PHP 32,000/yr`), local sponsor banners (`PHP 36,000/yr` from Y2), and white-labeling (`PHP 240,000/yr` from Y5).
  - **Lean Launch & Cashflow:** `PHP 57,000` Year 0 upfront cost; inflows exceed outflows in Years 1–3 under honoraria (`PHP 72,000/yr`).
  - **Year 4+ Scale Gate:** Full-time salaries (`PHP 1.44M/yr`) begin in Year 4; long-term break-even depends on accelerating institutional desk & white-label adoption.
- **Visual Graphic:** Embedded Business Model Revenue & Cost Baseline Chart (`fig_business_model_chart.png`).
- **Speaker Notes:** Be transparent and realistic (matching Rubric Criterion 4): explain the free user tier, the 4 institutional revenue lines, the PHP 57,000 startup cost, positive early cashflow in Years 1–3, and the Year 4+ adoption sensitivity noted in our feasibility model.

---

### Slide 6 — Team & Execution Capability
- **Heading (`28 pt bold`):** Team `404 Not Found` & Execution Readiness
- **Large Key Points (`18–20 pt`):**
  - **Documented Core Roles:** **Business Lead** (`Monarch Renante G. Asis`) and **Technical Lead** (`Monarch Renante G. Asis`).
  - **Architecture & Schema Baselined:** Idempotent 9-table, 5-enum `v1.0.0` Supabase PostgreSQL schema with dual-key (`id` / `*_uuid`), RLS, and PL/pgSQL privacy triggers.
  - **Full Requirements & Sizing Done:** `8` User Requirements, `13` Functional Requirements, `6`-actor Use Case Model, and `86` COSMIC CFP (`40` SFP EPs; `22` FPA processes).
  - **Disciplined Delivery Stack:** React, TypeScript, Node.js, Kotlin, and Supabase under a maturity-gated `main` → `beta` → `release` workflow.
- **Footnote (`10–11 pt`):** App repositories (`found-it-web`, `found-it-api`, `found-it-android`) are currently in specification baseline prior to scaffolding.
- **Speaker Notes:** Show strong technical execution capability: while app code has not been scaffolded yet, the entire architecture, 9-table SQL schema with automated triggers, requirements, and three-method sizing are already complete. Mention each team member's real name and contribution manually.

---

### Slide 7 — Call to Action
- **Heading (`28 pt bold`):** Launch the Campus Pilot With Us
- **Large Key Points (`18–20 pt`):**
  - **Partner With `found-it`:** Onboard your campus or LGU lost-and-found desk onto the 4-zone pilot (`PHP 1,500/mo` subscription + `PHP 8,000` setup).
  - **Next Execution Milestone:** Scaffold `found-it-api`, `found-it-web`, and `found-it-android`, followed by QA (`beta`) and independent alpha/beta/RC testing.
  - **Review & Connect:** `asismonarch@gmail.com` | `https://github.com/mrAsis1/found-it-specs`
- **Tagline Footer (`18 pt`):** Privacy-first recovery powered by community trust—never financial bait.
- **Speaker Notes:** Close with a clear, confident ask for campus/LGU pilot partners and project feedback, pointing reviewers to our specification repository and team contact email.

---

## Repository Artifact Traceability

| Slide | Supporting `found-it-specs` Artifacts |
|---|---|
| **Slide 1 — Project Name & Contact** | `analysis/business-logic-v1.1.md`, `planning/sense-making.md`, `development/git-guidelines.md` |
| **Slide 2 — Problem** | `planning/sense-making.md` (DICT & PSA 2025; Gouert & Tsoutsos 2022; Nguyen 2026; Frey & Jegen 2001; Arora & Razavian 2021; RA 10173) |
| **Slide 3 — Solution** | `analysis/business-logic-v1.1.md`, `analysis/business-requirements.md`, `analysis/use-case-model.md`, `design/db-design-choices.md`, `design/db-schema/v1.0.0.sql`, `development/skills/01_ARCHITECTURE.md`, `development/skills/09_SECURITY.md` |
| **Slide 4 — Market Opportunity** | `planning/feasibility-analysis.md`, `planning/sense-making.md` (Cohn et al. 2019; Gascon et al. 2023; Golpeo et al. 2025; DICT & PSA 2025; RA 10929; RA 12254), `design/db-schema/v1.0.0.sql` |
| **Slide 5 — Business Model** | `planning/feasibility-analysis.md`, `analysis/business-logic-v1.1.md`, `development/skills/09_SECURITY.md` |
| **Slide 6 — Team & Execution** | `planning/feasibility-analysis.md`, `analysis/project-estimation.md`, `analysis/project-estimation-sfp.md`, `analysis/project-estimation-cosmic.md`, `design/db-schema/v1.0.0.sql`, `development/skills/11_TESTING.md`, `development/skills/13_DEPENDENCIES.md`, `development/skills/15_KNOWN_LIMITATIONS.md` |
| **Slide 7 — Call to Action** | `planning/feasibility-analysis.md`, `analysis/business-logic-v1.1.md`, `development/git-guidelines.md` |

---

## Flagged Missing Evidence (For Manual Completion in LE 3 Step 1.b)

Per LE 3 instructions, no unverified figures were invented for gaps not present in `found-it-specs/`:
1. **Team Contact & Lead Info (Slides 1, 6, 7):** Updated with `Monarch Renante G. Asis` (Business Lead & Technical Lead) and `asismonarch@gmail.com` to match `Pitch Deck.pptx`.
2. **National TAM / Total Student Population Counts (Slide 4):** `found-it-specs/` provides the `98.8%` mobile internet adoption figure and the project's concrete SOM (`5` pilot desks → `18` scaled desks + `2` white-label licenses), but does not include total national campus or municipal counts.
3. **Live Software UI Screenshots & Traction Metrics (Slides 3, 6):** `found-it-web`, `found-it-api`, and `found-it-android` contain only `AGENTS.md` (unscaffolded), so no runtime screenshots, active user counts, or executed test metrics exist yet.
