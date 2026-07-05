---
name: repomix
description: Pack an entire repository (local or remote GitHub) into a single AI-friendly file using the repomix CLI. Use when the user wants to share a whole codebase with an AI, generate a repo snapshot/dump, analyze a remote repository without cloning, prepare code for review or migration planning, count tokens per file, or says "pack the repo", "repomix", "export the codebase", "one file for AI". Supports compression (~70% token reduction), include/ignore globs, and a built-in secret scanner.
---

# Repomix — repository → one AI-ready file

CLI (verified v1.16.0) that flattens a repo into a single structured file: directory tree + all file contents + token counts, with a Secretlint security scan so credentials don't leak into the output.

## Machine note (Sobhan's Mac)
`~/.npm` has root-owned files that break npx. ALWAYS prefix:
```bash
npm_config_cache=/tmp/npm-cache-noxioai npx -y repomix ...
```

## Core recipes

```bash
# Pack current repo → repomix-output.xml
npx -y repomix

# Recommended default: compressed markdown (≈70% fewer tokens, keeps code structure)
npx -y repomix --compress --style markdown -o packed.md

# Pack a REMOTE GitHub repo without cloning (great for evaluating libraries)
npx -y repomix --remote yamadashy/repomix --compress
npx -y repomix --remote https://github.com/user/repo --remote-branch dev

# Only part of the repo
npx -y repomix --include "src/**,docs/**" --ignore "**/*.test.ts,**/fixtures/**"

# Which files eat the most tokens? (budget analysis)
npx -y repomix --token-count-tree

# Persistent settings for a project
npx -y repomix --init        # creates repomix.config.json
```

## Choosing options

| Goal | Flags |
|---|---|
| Feed codebase to an LLM chat | `--compress --style markdown` |
| Full-fidelity archive/review | no `--compress`, `--style xml` |
| Huge repo over context limits | `--split-output <size>` or tight `--include` |
| Evaluate a dependency/library | `--remote <owner>/<repo> --compress` |
| Doc-only pack | `--include "**/*.md"` |

## Rules
1. **Never disable the security check** (`--no-security-check`) when output leaves the machine — it's what catches committed secrets before they're shared.
2. Respect `.gitignore` defaults; output lands in the repo root — add `repomix-output.*`/`packed.md` to `.gitignore` or write to `/tmp`.
3. Big repos: run `--token-count-tree` first, then trim with `--include`/`--ignore` instead of shipping 500K tokens.
4. Output is a *snapshot* — regenerate after changes; don't let stale packs mislead an analysis.

## Plays well with
- `codebase-onboarding` / `claude-mem:learn-codebase` — pack first, analyze the pack
- `code-review` prep — pack a branch for external review
- Migration planning (e.g. Vue→React) — pack, then diff-plan against the target stack
