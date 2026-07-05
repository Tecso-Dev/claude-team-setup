---
name: cv-builder
description: Build a personal CV / résumé as BOTH an animated web page and a matching downloadable PDF from a single structured JSON data file. Use when the user wants to create, update, redesign, export, or deploy a CV, résumé, or personal profile/portfolio page. Keeps web and PDF in sync from one source of truth. Handles theming, motion, ATS-friendliness, bilingual (e.g. EN/FA) content, and deployment to Vercel/Netlify/GitHub Pages.
---

# CV Builder

Turn one structured data file into a polished, animated **web CV** and a **matching PDF**, so the two never drift apart. Designed to be reusable for anyone, and pre-seeded for Sobhan Azimzadeh (see `data/sobhan-cv.json`).

## Core principle: single source of truth

All CV content lives in ONE JSON file that validates against `assets/cv.schema.json`. The web page and the PDF are both rendered from it. Never hand-edit the web HTML or the PDF directly — edit the JSON and regenerate.

```
data/<person>-cv.json   ──►  web-cv.html  (animated, deployable)
                         └─►  cv.pdf       (print-optimized, ATS-safe)
```

## Workflow

### 1. Gather / confirm data
- Load or create `data/<person>-cv.json` following `assets/cv.schema.json`.
- Fill every section you have real data for. Mark unknowns with `"TODO"` so gaps are visible — never invent employment dates, degrees, or metrics.
- If the user has an old CV (paste, PDF, or DOCX), extract from it. If they have a GitHub, mine languages/projects with `gh` to enrich `skills` and `projects`.
- Distinguish **verified facts** from **self-reported marketing claims** (revenue, user counts). Keep marketing claims in the `highlights` array, not fabricated into experience bullets.

### 2. Build the web CV
- Copy `assets/web-cv-template.html`, inline the person's JSON into the `CV_DATA` constant, and adjust the `--accent` / theme tokens.
- The template already implements: scroll-triggered fade/stagger motion (IntersectionObserver), responsive layout, dark theme with print override, and semantic/accessible markup. Keep it self-contained (no build step) unless the user wants Vue/Nuxt (see references).
- For richer motion or a Vue/Nuxt integration, pull in the `motion-foundations`, `motion-patterns`, `impeccable`, or `ui-ux-pro-max` skills by name.

### 3. Export the matching PDF
- Preferred (guarantees visual match): print the web CV to PDF via the browser's print dialog — the template's `@media print` block flattens animations, switches to an ink-friendly light theme, and fits A4. See `references/pdf-and-deploy.md`.
- Alternative (ATS-optimized, sendable): generate a clean single-column PDF/DOCX from the SAME JSON using the `anthropic-skills:pdf` or `anthropic-skills:docx` skills. Use this version for applicant-tracking systems.

### 4. Deploy (optional)
- The web CV is one static file — deploy to Vercel, Netlify, or GitHub Pages. Steps in `references/pdf-and-deploy.md`.

## Quality checklist (before calling it done)
- [ ] Every date/metric is real or a visible `TODO` — nothing invented.
- [ ] Web and PDF are generated from the SAME JSON (they match).
- [ ] Contact links work; email/phone are correct.
- [ ] Passes a quick a11y pass (headings in order, alt text, contrast) — use `frontend-a11y` / `accessibility`.
- [ ] ATS version is single-column, no images-as-text, standard section names.
- [ ] Bilingual content (if any) renders correctly, including RTL for Farsi.

## Files
- `assets/cv.schema.json` — data contract.
- `assets/web-cv-template.html` — self-contained animated template.
- `references/pdf-and-deploy.md` — PDF export + hosting.
- `data/sobhan-cv.json` — seeded example (Sobhan Azimzadeh).
