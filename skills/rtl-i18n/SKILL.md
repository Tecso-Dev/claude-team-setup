---
name: rtl-i18n
description: Build or retrofit right-to-left (RTL) and multilanguage support in web apps — Persian/Farsi first, also Arabic and Hebrew. Use when the user mentions RTL, Farsi, Persian, فارسی, Arabic, bilingual EN/FA sites, i18n, localization, translation files, language switchers, Jalali/Shamsi dates, Persian digits, or mirrored layouts. Covers logical CSS properties, dir switching, bidi text gotchas, Persian typography (Vazirmatn, ZWNJ half-space), number/date localization, and framework recipes for Vue/Nuxt, React/Next, and plain HTML.
---

# RTL + i18n (Persian-first)

Make interfaces genuinely native in RTL languages — not "flipped English". Persian is the primary target (Sobhan's audience is bilingual EN/FA); the same rules cover Arabic and Hebrew with noted differences.

## The 10 rules that prevent 90% of RTL bugs

1. **Set direction at the root, per locale**: `<html lang="fa" dir="rtl">`. Never sprinkle `dir` on random divs; nest `dir` only for embedded opposite-direction blocks.
2. **Logical CSS properties ONLY.** `margin-inline-start`, `padding-inline-end`, `inset-inline-start`, `border-start-start-radius`, `text-align: start`. Every `left`/`right` in CSS is a future RTL bug. Audit with: `grep -rnE '(margin|padding|border|text-align|float|left|right)[^-]' styles/ | grep -vE 'inline|block|start|end'`.
3. **Flex/Grid mirror for free** — they follow `dir` automatically. Manual x-offsets (`translateX`, absolute `left`) do NOT: multiply by a direction factor (`--dir: 1 / -1` custom property trick: `transform: translateX(calc(var(--dir) * 12px))`).
4. **Icons: flip directional, keep symbolic.** Flip: arrows, chevrons, back/forward, progress, send. Never flip: logos, clocks, media play (▶ stays), checkmarks, numbers. Use `[dir="rtl"] .icon-directional { scale: -1 1; }`.
5. **Bidi text will bite you**: English words, URLs, code, and numbers inside Persian text. Wrap user-generated or mixed fragments in `<bdi>`; use `&lrm;`/`&rlm;` (or `‎`/`‏`) when punctuation lands on the wrong side (classic: "سلام Vue!" renders broken).
6. **Persian digits are a product decision.** Formal/UI text: Persian digits (۱۲۳) via `Intl.NumberFormat('fa-IR')`. Technical content (code, phone-input, IDs): keep Latin digits. Pick per-context, be consistent. Always parse user input accepting BOTH digit sets.
7. **Dates: Persian users expect Jalali (Shamsi)**, not Gregorian. `new Intl.DateTimeFormat('fa-IR-u-ca-persian', {dateStyle:'full'}).format(d)` — no library needed for display. For date *math*/pickers use `date-fns-jalali` or `jalaali-js`. Arabic locales: Gregorian or Hijri by country — ask.
8. **Persian typography**: font with real Persian glyphs — **Vazirmatn** is the safe default (IRANSans/IRANYekan are common commercial choices). `letter-spacing: 0` always (Persian/Arabic letters connect; spacing shatters words). Line-height ~1.7-1.8 for Persian body text (taller script). **ZWNJ (نیم‌فاصله, U+200C)** is required for correct Persian: می‌روم not می روم — translators must use it; don't strip it in sanitizers.
9. **Translation files: keys by meaning, never by English text.** `"cta.start_project"` not `"Get Started"`. No string concatenation — use ICU/interpolation with placeholders, because word order changes: `"welcome": "{name} خوش آمدی"`.
10. **The language switcher is UI, not a flag.** Show each language in itself ("فارسی" / "English"), persist choice (cookie + profile), reflect in URL (`/fa/...`) for SEO, and set `hreflang` alternates.

## Framework recipes (details in references/framework-recipes.md)

- **Vue/Nuxt (Sobhan's main stack)**: `@nuxtjs/i18n` with `strategy: 'prefix_except_default'`, lazy-loaded locale files, `dir` computed from locale in `app.vue`/layout. Vue-only: `vue-i18n` v9+.
- **React/Next**: `next-intl` (App Router) or `react-i18next`; set `dir` in root layout from locale.
- **Plain HTML/CSS**: `dir` + `:dir(rtl)` selector (or `[dir="rtl"]` fallback) + logical properties covers most static sites.
- **Tailwind**: use logical utilities (`ms-*`, `me-*`, `ps-*`, `pe-*`, `start-*`, `end-*`) — never `ml/mr/pl/pr` in bilingual projects. `rtl:` variant exists for exceptions.

## Retrofit workflow (existing LTR site → bilingual)
1. Inventory hardcoded strings → extract to locale files (keys by meaning).
2. CSS audit: physical → logical properties (grep from rule 2); fix absolute positioning and transforms.
3. Add `dir`/`lang` switching wired to locale; load Persian font subset (woff2, `font-display: swap`).
4. Localize numbers/dates per rules 6-7.
5. Mirror-test every screen side by side; run the checklist below.
6. SEO: per-locale URLs, `hreflang`, translated meta/OG tags.

## Acceptance checklist
- [ ] No horizontal scrollbar or clipped text in RTL at 360px width.
- [ ] All directional icons flip; symbolic ones don't.
- [ ] Mixed EN-in-FA strings render with correct punctuation sides (`<bdi>`/marks where needed).
- [ ] Persian text uses ZWNJ correctly; `letter-spacing: 0`; line-height ≥1.7.
- [ ] Dates show Jalali, numbers show chosen digit style, consistently.
- [ ] Forms accept Persian AND Latin digits; validation messages localized.
- [ ] Language switcher: native names, persists, updates URL + `hreflang`.
- [ ] Animations/carousels advance in reading direction (RTL = rightward start).

## Files
- `references/framework-recipes.md` — copy-paste setups for Nuxt, Vue, Next, react-i18next, Tailwind config.
- `references/persian-cheatsheet.md` — ZWNJ usage, digit/date snippets, font stacks, common broken-rendering fixes.
