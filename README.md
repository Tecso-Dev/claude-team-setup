# TECSO — Claude Code Team Setup

One-command setup that gives every TECSO teammate the same Claude Code super-powers: **300 skills** (engineering, DevOps, UI/UX, marketing, and 5 custom TECSO skills) plus instructions for the personal integrations.

## Quick install

```bash
git clone https://github.com/Tecso-Dev/claude-team-setup.git
cd claude-team-setup
./install.sh
```

Restart Claude Code. Done — all skills are live.

**Updating later** (when the team improves a skill):

```bash
git pull && ./install.sh --force
```

`--force` overwrites existing skills with the repo versions; without it, only new skills are added.

## What's inside

- **~280 skills from [affaan-m/ECC](https://github.com/affaan-m/ECC)** — language patterns (Go, Python, PHP, Vue, React, Kotlin, Swift…), DevOps (Docker, K8s, CI/CD), databases, security, testing, marketing, and much more.
- **14 workflow skills from [obra/superpowers](https://github.com/obra/superpowers)** — brainstorming, TDD, systematic debugging, planning.
- **UI/UX**: `ui-ux-pro-max`, `impeccable`, `task-observer`.
- **5 custom TECSO skills**:
  | Skill | What it does |
  |---|---|
  | `q-method` | Pre-coding gate: analyze all sides → ask clarifying Qs → mini-spec approval → then code |
  | `site-ceo` | Virtual CEO for web properties: audits, offers/pricing (incl. Iran payment constraints), roadmaps |
  | `rtl-i18n` | Persian-first RTL + multilanguage engineering (ZWNJ, Jalali dates, Nuxt/Next recipes) |
  | `seo-geo-marketing` | SEO + GEO (Generative Engine Optimization) + marketing loop strategy |
  | `cv-builder` | One JSON → animated web CV + matching PDF (bring your own data file) |

### Two usage notes

1. **Invoke deep-alphabet skills by name.** Claude Code only auto-triggers reliably on the first ~90 skills (alphabetical); for the rest say e.g. *"use the vue-patterns skill"* or *"apply q-method"*.
2. `cv-builder` ships without personal data — create your own `skills/cv-builder/data/<you>-cv.json` following `assets/cv.schema.json`.

## Per-person setup (one time, ~10 minutes)

### 1. GitHub CLI

```bash
gh auth login
# → GitHub.com → HTTPS → Login with a web browser
```

### 2. 21st.dev Magic MCP (pre-built UI components)

Get a free API key at [21st.dev](https://21st.dev) (Magic → console), then:

```bash
claude mcp add magic --env API_KEY="YOUR_KEY" -- npx -y @21st-dev/magic@latest
```

Free tier: unlimited component search, 100 AI generations/month.

### 3. claude-mem (persistent cross-session memory) — optional but recommended

The upstream installer of v13.9.x/13.10.0 is broken (tree-sitter dev-dependency conflict). Working recipe:

```bash
# 1. Run the installer — it aborts partway but registers the plugin:
npx claude-mem@13.9.3 install || true

# 2. Repair (installs Bun + plugin cache deps):
npx claude-mem@13.9.3 repair

# 3. Fix the marketplace deps (conflicts are dev-only; use a clean npm cache):
cd ~/.claude/plugins/marketplaces/thedotmack
npm install --omit=dev --legacy-peer-deps --cache /tmp/npm-cache-clean

# 4. Start the worker:
node dist/npx-cli/index.js start
```

⚠️ Do **not** run `claude-mem update` until upstream fixes the installer — re-apply this recipe if it breaks.

### 4. Claude in Chrome extension — optional

Install the Claude extension in Chrome and sign in — enables browser automation (note: some domains like LinkedIn are blocked by Anthropic policy).

## License & attribution

This repo redistributes MIT-licensed skill collections with attribution — see [ATTRIBUTIONS.md](ATTRIBUTIONS.md). TECSO custom skills are MIT — see [LICENSE](LICENSE).

---

Maintained by [Sobhan Azimzadeh](https://github.com/sobhanaz) / [TECSO](https://github.com/Tecso-Dev). PRs from teammates welcome — improve a skill, push, everyone benefits.
