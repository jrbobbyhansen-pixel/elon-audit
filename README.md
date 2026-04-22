# elon-audit

**First-principles surgical codebase audit for Claude Code.**

One command. 100% file coverage via parallel agents. Every bug, every waste, every risk surfaced with exact fixes — ranked P0→P2 and delivered as an executable plan.

Built by [Bobby Hansen Jr.](https://github.com/jrbobbyhansen-pixel).

---

## What It Does

`/elon-audit` tears through your entire codebase like Elon's engineering team on day one:

1. **Inventory** — LOC counts, stack detection, parallel agents assigned to every directory
2. **Physics Test** — builds the project, captures pass/fail, smoke-tests core paths
3. **Delete/Trim** — dead code, unused deps, duplicate logic, debug logs in production, asset bloat
4. **Risk/Edge Proof** — security vulnerabilities, race conditions, memory leaks, missing auth, CVEs, test gaps
5. **Handoff** — `AUDIT.md` in the repo root, Obsidian wiki entry, Claude memory update

All 5 phases run every time. Build failures don't abort the audit — they become P0 findings.

---

## The Priority System

Every finding lands in one of three tiers, executed in order:

| Tier | What it catches |
|------|----------------|
| **P0 — Kill Shots** | Crashes, security vulns, hardcoded secrets, broken auth, data loss, race conditions, build errors |
| **P1 — Performance & Waste** | Memory leaks, main-thread blocking, redundant calls, dead code, skipped tests, build warnings |
| **P2 — Supercharge** | Half-built features, algorithm improvements, localization gaps, App Store compliance, config hygiene |

**Dependency rule:** If a P1 fix depends on a P2 prerequisite, that P2 gets promoted. Nothing moves down until its tier is 100% resolved and the build passes.

One commit per completed tier: `[elon-audit] P0: kill shots — N fixes`

---

## Install

```bash
git clone https://github.com/jrbobbyhansen-pixel/elon-audit
cd elon-audit
./install.sh
```

Or manually:

```bash
mkdir -p ~/.claude/skills/elon-audit
cp SKILL.md ~/.claude/skills/elon-audit/SKILL.md
```

Then start a new Claude Code session — `/elon-audit` will appear in the slash command menu.

---

## Usage

```bash
# Full audit — auto-detects stack
/elon-audit

# Explicit build command
/elon-audit --build "xcodebuild -scheme KeepApp -destination 'platform=iOS Simulator,name=iPhone 16'"
```

Run from inside the project directory. The skill audits everything under the current working directory.

---

## What Gets Audited

**Security**
- Hardcoded secrets (`sk_live_`, `Bearer `, `.env` committed to git)
- Missing RLS on Supabase tables
- Entitlements mismatched to build target
- `.gitignore` not covering credential files
- Dependency CVEs (critical → P0, medium → P1)

**Code Quality**
- Force-unwraps on live paths
- Missing error handling on auth, payments, persistence
- Race conditions / `@MainActor` violations
- Synchronous operations on main thread
- Retain cycles and memory leaks

**Waste**
- Dead code (zero callers, grep-verified)
- Unused dependencies (exact removal commands)
- Duplicate logic >10 LOC
- Debug logs not gated by `#if DEBUG`
- Asset bloat over 500KB

**Tests**
- Broken or skipped tests
- Coverage gaps on P0 paths (auth, payments, data persistence)

**Platform (iOS)**
- Privacy manifest completeness
- Deprecated API usage before deployment target
- Debug flags in release builds
- Version/build number mismatches across targets

---

## After the Audit

Every run produces:
- Inline audit report with P0/P1/P2 findings + exact fixes
- `AUDIT.md` in the repo root (full record)
- Obsidian wiki note at `~/clawd/wiki/systems/[appname]-audit-YYYY-MM-DD.md`
- Claude project memory update

After all tiers are committed:
```
Audit complete. Run /elon-audit again to verify zero new findings.
```

---

## Philosophy

> Delete what isn't proven. Fix what's broken. Supercharge what's verified.

No vague recommendations. No "consider refactoring." Every finding ships with a specific, executable fix — or an honest `[NEEDS MANUAL CONFIRM]` when it can't be verified automatically.

Designed to be run repeatedly. The second pass after a clean first pass should come back near-empty.

---

## Requirements

- [Claude Code](https://claude.ai/code) (CLI or desktop app)
- The skill runs entirely within Claude Code — no external dependencies required
- Obsidian wiki integration requires `~/clawd/wiki/` vault (optional — skip if not using Obsidian)
