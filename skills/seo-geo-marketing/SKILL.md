---
name: seo-geo-marketing
description: Grow a site's visibility in BOTH classic search (SEO / Google ranking) and AI answer engines (GEO — Generative Engine Optimization for ChatGPT, Perplexity, Google AI Overviews, Bing Copilot), plus the surrounding marketing engine. Use when the user asks about Google ranking, SEO strategy, GEO, AI search visibility, being cited by ChatGPT/Perplexity, keyword or content strategy, backlinks, marketing plans, traffic growth, or Persian/Iran-market search. Personalized for Sobhan's properties (tecso.team, noxioai, GitHub sobhanaz) with bilingual EN/FA search.
---

# SEO + GEO + Marketing

Modern search has two gates: **Google's ranked list** (SEO) and **AI engines' synthesized answers** (GEO). A site now needs to *rank* in one and *get cited* in the other. This skill owns strategy for both, plus the marketing loop that feeds them.

Division of labor: baseline technical SEO execution (robots, canonicals, CWV, sitemaps, schema validation) → delegate to the `seo` skill. Persian/RTL implementation → `rtl-i18n`. Content production → `content-engine`/`article-writing`. Business priorities → `site-ceo`. This skill decides what to target, why, and how visibility compounds.

## Part 1 — SEO (Google ranking)

### Strategy rules
1. **Win winnable queries first.** New/small sites (tecso.team, noxioai) must target long-tail, low-competition intent ("nuxt agency iran", "AI tool for X in Persian") before head terms ("web agency"). Check real SERPs: if page 1 is all DR70+ giants, pick a longer tail.
2. **One page = one intent.** Map every target query to exactly one URL before writing. Cannibalization (two pages, same intent) kills both.
3. **Topic clusters beat scattered posts.** Pillar page + 5-10 supporting articles interlinked → topical authority. For TECSO: "Vue/Nuxt development" pillar. For noxioai: its core problem space.
4. **E-E-A-T is Sobhan's edge**: real projects on GitHub, real case studies with numbers, author pages linking to sobhanaz profiles. Anonymous agency-speak loses; named-engineer-who-ships wins.
5. **Links still matter; earn, don't buy.** Best available link sources here: open-source repos with real users (README → site), technical guest posts, tool directories, HN/Product Hunt launches, Persian tech media (Zoomit, Virgool, Digiato-adjacent blogs).

### Persian / Iran market notes (always apply for FA pages)
- Google is dominant in Iran — but **Google Ads and Google Business Profile are unavailable/limited for Iranian entities** (sanctions). Organic + content is not optional there; it's the ONLY Google channel. Factor this into every plan.
- Persian keyword research ≠ translation: Iranians search in different phrasings, often mixing English tech terms into Persian sentences ("آموزش react"). Mine: Google autocomplete on .com with fa, Virgool tags, Persian YouTube titles.
- hreflang fa/en pairs, per-locale sitemaps, translated meta — implementation via `rtl-i18n` + `seo` skills.
- Persian content competition is much thinner than English → FA articles can rank fast and establish the brand cheaply. Quick wins live here.

## Part 2 — GEO (Generative Engine Optimization)

AI engines (Google AI Overviews, ChatGPT Search, Perplexity, Copilot) don't rank pages — they **select, synthesize, and cite sources**. Optimize for being the source they quote.

### What makes content citable by AI engines
1. **Direct answers up front.** Each page answers its core question in the first 1-2 sentences, plainly, then elaborates. Engines lift concise, self-contained passages.
2. **Facts with numbers and dates.** "Reduced load time 3.2s → 0.9s in March 2026" is citable; "blazing fast" is not. Add statistics, benchmarks, concrete outcomes — engines preferentially cite quantified claims.
3. **Quotable structure**: descriptive H2/H3 phrased as questions users ask, FAQ blocks, definition boxes, step lists, comparison tables. One idea per paragraph.
4. **Entity clarity.** State plainly what each thing IS: "Noxioai is a [category] that [does what] for [whom]." Engines must be able to resolve your brand as an entity. Reinforce with Organization/Product/FAQ/Article schema (JSON-LD), consistent naming everywhere, and an About page that reads like a Wikipedia stub.
5. **Be where engines retrieve from**: GitHub READMEs, Stack Overflow answers, Reddit threads, dev.to/Hashnode mirrors, YouTube transcripts, comparison/"best X" listicles. Brand *mentions* in these corpora influence AI answers even without links.
6. **`llms.txt`** at site root (emerging standard): a markdown map of what the site/product is and its key pages — cheap to add, growing adoption.
7. **Freshness + "according to" attribution**: engines favor recently-updated sources with clear authorship and dates. Show updated-on dates honestly.

### GEO measurement (monthly)
Ask ChatGPT, Perplexity, and Google (AI Overviews) the queries you care about: "best [category] tools", "what is noxioai", "[problem] site:reddit alternatives". Log: cited? mentioned? competitor cited instead? Track the citation share over time like rankings.

## Part 3 — The marketing loop (what feeds both engines)

Weekly compounding loop, ordered by leverage for Sobhan:
1. **Ship → write.** Every real project/feature becomes a technical article (EN) + FA adaptation. One source, two markets — `content-engine` executes.
2. **Distribute where retrieval happens**: GitHub (README/discussions), LinkedIn (manual post — drafts via `personal-brand-strategist`), X, dev.to mirror with canonical tag, Virgool for FA.
3. **Launch moments**: Product Hunt / Hacker News for noxioai milestones — one good launch seeds years of AI-engine citations.
4. **Email list from day one** (even a simple form) — the only channel no algorithm can take away.
5. **Case studies with real numbers** on tecso.team — they are simultaneously SEO content, GEO citation bait, and sales collateral. Never fabricate numbers.

## Workflows

**A. Full visibility audit** (given a URL): technical pass (delegate to `seo`) → keyword/intent map vs current pages → GEO citability pass (rules above, score each) → competitor citation check in 3 AI engines → deliver: scorecard + top 5 moves ranked by impact×ease + one 2-week experiment.

**B. New content brief**: target query + intent → SERP + AI-answer reconnaissance (who ranks, who's cited, what's missing) → outline with direct-answer opening, question-phrased H2s, quantified claims to include, schema type, FA variant decision.

**C. noxioai pre-launch GEO setup**: entity-clear About + llms.txt + Organization/Product schema + GitHub README alignment + 3 seed articles answering the exact questions future users will ask AI engines.

**D. Monthly report**: GSC clicks/impressions by cluster, ranking movements, AI citation log, one kept/killed experiment, next month's top 3.

## Anti-patterns (refuse these)
Keyword stuffing, AI-spam content farms, buying links, fake reviews/metrics, doorway pages, hidden text, mass-generated near-duplicate pages. They get sites deindexed and brands excluded from AI answers — the opposite of the goal. Sustainable visibility only.
