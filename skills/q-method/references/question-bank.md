# Q Method — question bank

Pick ONLY decision-changing questions. Each shows: the question, why it matters, and Sobhan-specific default if he says "you decide".

## 1. Purpose & users
- "Who is the FIRST user of this — you, a client, or the public?" → changes polish bar, auth needs, i18n. *Default: assume public-facing portfolio-quality.*
- "What job does this do for them in one sentence?" → becomes the entity paragraph (see `seo-geo-marketing`) and the README line.
- "Is this a shipping product or a learning project?" → shipping = strongest stack (Vue/Nuxt, PHP/Python); learning = Go/new tech acceptable with slower pace. *Never assume — this changes everything.*

## 2. Scope & MVP
- "If we could only ship ONE screen/endpoint this week, which?" → forces real priority.
- "What are we explicitly NOT building in v1?" → write the answer into the spec's OUT OF SCOPE.

## 3. Data
- "What data do we store about users? Any of it sensitive (emails, phones, payments, national IDs)?" → drives security round depth + DB choice.
- "Where should data live?" *Default: Postgres for relational (postgres-patterns skill), SQLite for tiny/local, files for content.*
- "What happens if this data is lost?" → backup requirements.

## 4. Security (never skippable for user-data features)
- "Login needed? Who can see/do what?" *Default: no auth until a feature requires it; when needed — session-based for server-rendered, JWT only with refresh rotation.*
- "Any user input rendered back? File uploads? " → XSS/upload validation plan.
- "Where do secrets/API keys live?" *Default: .env + never committed; check .gitignore in Phase 5.*
- "Public API? Rate limiting from day one?" *Default: yes if public.*
- For payments: "Zarinpal/IDPay (Iran) or international (crypto/intermediary)? Both?" → completely different integrations; see `site-ceo` Iran notes.

## 5. Design & UX
- "Show me 1-2 sites whose look you like" → faster than any adjective conversation.
- "Motion level: calm (subtle fades) / lively (scroll reveals, like your profile) / showcase (heavy animation)?" *Default: lively — matches his brand. Execute with motion-foundations/motion-patterns.*
- "Dark, light, or both?" *Default: dark-first (his aesthetic), light for print/docs.*
- "Mobile-first?" *Default: yes, always.*

## 6. Architecture & stack
- Frontend *default: Nuxt 3 (his strongest, SSR+SEO free). Vite+Vue for pure SPA tools. React only if ecosystem forces it.*
- Backend *default: none until needed (static/SSR first) → then Nuxt server routes → separate PHP/Python API for heavy logic → Go ONLY if he confirms learning-vehicle or infra-tool.*
- "Monorepo or separate repos?" *Default: single repo until a second deployable exists.*

## 7. Integrations
- "Email sending? Analytics? Which AI provider?" *AI default: Claude API (see claude-api skill for model choice); check Iran-accessibility of every third-party service before committing.*

## 8. Language & market
- "EN, FA, or both — and which launches first?" *Default: both, EN-first structure with @nuxtjs/i18n wired from day one (rtl-i18n skill) — retrofitting RTL is 5x the work.*

## 9. Performance & scale
- "Realistic users in month one?" (honest answer is usually <100 — don't gold-plate) → static/SSR + CDN beats microservices for every project at this stage.

## 10. Deployment & ops
- "Where hosted?" *Default: Vercel/Netlify frontend (Iran-reachable), VPS for backends needing Iran access. Cloudflare in front.*
- "Custom domain ready?" (remember: cv.tecso.team was lost — confirm domain ownership before promising URLs)
- "CI/CD from day one?" *Default: yes, GitHub Actions with his workflow-scoped token — deployment-patterns skill.*

## 11. Budget & time
- "Deadline or milestone driving this?" · "Paid services OK or free-tier only?" *Default: free-tier only until revenue.*

## 12. Success criteria
- "In 30 days, what number/outcome makes this a win?" → one metric, written into the spec (site-ceo's One Metric rule).

## Round design
Round 1 (always): purpose/users + scope + shipping-vs-learning + language/market.
Round 2 (as needed): security + data if user data exists; design + motion if UI-heavy.
Round 3 (rare): integration/deploy specifics.
Then: state remaining assumptions in the spec and proceed.
