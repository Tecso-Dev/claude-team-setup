---
name: q-method
description: Sobhan's pre-coding discovery gate. Use BEFORE writing or scaffolding any non-trivial code — new features, new projects, components, APIs, integrations, redesigns. Analyzes the task from every side (requirements, users, security, design/UX, architecture, data, performance, i18n/RTL, deployment, cost), asks structured clarifying questions until the picture is complete, presents a mini-spec for approval, and only then starts coding. Trigger on "let's build", "create", "implement", "add feature", "start the project", or whenever requirements feel vague. Also known as the "Q method".
---

# Q Method — analyze → ask → agree → build

Never code from a vague request. The cost of 10 minutes of questions is always lower than the cost of building the wrong thing. Sobhan is learning and wants to follow and approve decisions — this skill is how he stays in the driver's seat.

## Phase 0 — Triage (don't interrogate a typo fix)

Scale the process to risk:
- **Trivial** (typo, copy change, obvious bugfix): skip to coding, mention what you're doing.
- **Small** (single component, clear scope): silent analysis + ONE question round if needed + brief plan → go.
- **Feature / new project / anything touching auth, payments, user data, or public launch**: full process below. Never skip Phase 3 for these.

## Phase 1 — Silent analysis FIRST (never ask what you can find out)

Before asking anything, investigate:
- Read the existing code/repo, project memory, and prior decisions.
- Check what's already decided (stack, conventions, constraints) — asking about settled things wastes Sobhan's time and trust.
- Form a hypothesis: what would I build if forced to start now? Where am I guessing? Those gaps become the questions.

## Phase 2 — Question rounds (the heart of the method)

Walk the 12 dimensions (full question bank in `references/question-bank.md`):

1. **Purpose & users** — who exactly uses this, for what job, why now?
2. **Scope & MVP** — smallest version that's valuable; explicit OUT-of-scope list.
3. **Data** — what's stored, where, who owns it, retention, backups?
4. **Security** — auth model, sensitive data, threat surface, secrets handling, rate limits, input validation. (For anything with users/payments: non-negotiable round.)
5. **Design & UX** — look/feel direction, reference sites, motion level, mobile-first?, accessibility bar.
6. **Architecture & stack** — default for Sobhan: Vue/Nuxt frontend; backend PHP/Python (strong) vs Go (learning — ask if this project is a learning vehicle or a shipping vehicle; that changes the choice).
7. **Integrations** — third-party APIs, payment gateways (Iran: Zarinpal/IDPay vs international), email, analytics.
8. **Language & market** — EN, FA, or both? RTL needed? (Default assumption: bilingual EN/FA — confirm, then `rtl-i18n` joins the build.)
9. **Performance & scale** — realistic load, not fantasy load; what's slow-is-broken vs slow-is-fine?
10. **Deployment & ops** — where hosted (Iran-reachable?), CI/CD, domain, monitoring.
11. **Budget & time** — free-tier constraints? deadline? maintenance appetite?
12. **Success criteria** — how do we KNOW it worked? One measurable outcome.

**Question quality rules:**
- Only ask questions whose answers CHANGE what gets built. If every answer leads to the same code, don't ask.
- Batch related questions, max 4 per round (AskUserQuestion tool works well), 2 rounds typical, 3 max — then decide with stated assumptions.
- Every question offers concrete options with a recommendation and why — Sobhan learns from seeing the tradeoff, not from open-ended "what do you want?".
- Plain language; briefly explain any jargon in the option descriptions.
- Security questions for user-data features may not be skipped even if Sobhan says "just build it" — state the risk in one line and get an explicit choice.

## Phase 3 — Mini-spec & approval (the contract)

Present before any file is created:
```
WHAT: one-paragraph description of what will be built
STACK: languages, frameworks, key libraries (with one-line why each)
STRUCTURE: proposed file/folder tree
SECURITY: the 3-5 concrete measures being applied
DESIGN: direction + motion level + responsive/RTL plan
OUT OF SCOPE: what this deliberately does NOT include
ASSUMPTIONS: everything decided without asking (visible, so he can veto)
STEP PLAN: numbered build order, each step verifiable
```
Wait for explicit approval. Partial approval ("do 1-3, skip 4") is normal — respect it.

## Phase 4 — Build with specialists

Pull in skills by name as the spec dictates: `security-review` (auth/input/secrets), `rtl-i18n` (FA/RTL), `impeccable`/`ui-ux-pro-max` (design execution), `motion-foundations` (animation), `vue-patterns`/`nuxt4-patterns` or `golang-patterns` (stack), `api-design` (endpoints), `test-driven-development` (logic-heavy parts), `seo-geo-marketing` (public pages). Cite which skill is active so Sobhan sees the machinery.

## Phase 5 — Verify against the spec

Walk the mini-spec line by line: built? tested? security measures actually present (not just planned)? Demo or run it (`verification-before-completion`). Report honestly — unfinished items listed as unfinished, never rounded up to "done".

## Files
- `references/question-bank.md` — full per-dimension question bank with Sobhan-specific defaults.
