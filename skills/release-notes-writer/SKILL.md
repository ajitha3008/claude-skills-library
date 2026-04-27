---
name: release-notes-writer
description: >
  Generates polished, user-facing release notes from a changelog, commit log,
  PR list, or freeform description of changes. Use this skill whenever the user
  asks to "write release notes", "generate a changelog entry", "document what
  changed in this version", "write CHANGELOG", "summarize this release", or
  pastes a list of commits/PRs and says "turn this into release notes". Also
  trigger for patch notes, version announcements, or any "what's new" content
  for a software release. Always use this skill — never attempt without it.
---

# Release Notes Writer

Turns raw commits, PR lists, or change descriptions into polished, readable
release notes that developers and end-users actually want to read.

---

## Input the user should provide

Ask for anything missing before generating:

| Field | Required | Example |
|---|---|---|
| **Version number** | Yes | `v2.4.0` / `1.0.0-beta.3` |
| **Changes / commits / PRs** | Yes | Paste raw list, diff summary, or describe |
| **Release type** | No | Major / Minor / Patch — infer from semver if given |
| **Audience** | No | End users (non-technical) / Developers / Mixed |
| **Format** | No | GitHub Markdown / Notion / Plain text / Keep a Changelog |
| **Release date** | No | Defaults to "today" if not given |
| **Breaking changes?** | No | Flag anything that breaks existing behavior |
| **Migration guide needed?** | No | For major versions or breaking changes |

---

## Output formats

### 1. GitHub Markdown (default)

```markdown
## [v2.4.0] — April 26, 2026

### 🚀 New Features
- **Feature name**: What it does and why users will care. (#PR)
- **Feature name**: Same pattern. (#PR)

### 🐛 Bug Fixes
- Fixed [description of bug] that caused [symptom]. (#PR)
- Resolved [issue] when [condition]. (#PR)

### ⚡ Improvements
- [What changed] is now [X% faster / more reliable / cleaner].
- [Component] has been updated to [benefit].

### 💥 Breaking Changes
> ⚠️ Action required before upgrading.

- **[Thing that broke]**: [What changed]. [Migration path].

### 🔧 Internal / Developer Changes
- [Dependency] updated from vX to vY
- [Refactor description]

### 📦 Full Changelog
[v2.3.0...v2.4.0](https://github.com/user/repo/compare/v2.3.0...v2.4.0)
```

---

### 2. Keep a Changelog format

```markdown
## [2.4.0] - 2026-04-26

### Added
- New feature description

### Changed
- What was updated and how behavior changed

### Deprecated
- Features that will be removed in a future version

### Removed
- Features removed in this release

### Fixed
- Bug description

### Security
- Vulnerability patched
```

---

### 3. User-facing announcement (non-technical)

```
What's New in [Product] v2.4

We shipped some great improvements this week. Here's what's new:

✅ [Feature] — [Plain English benefit for the user]
✅ [Feature] — [Why this makes their life easier]

🐛 We also fixed:
- [Bug description in plain language]

Questions? Reply to this email or visit our docs at [link].
```

---

## Commit message decoding guide

When the user pastes raw commits, translate them like this:

| Raw commit | Release note |
|---|---|
| `fix: null pointer in UserService.getById` | Fixed a crash that occurred when looking up users by ID |
| `feat: add bulk export to CSV` | **Bulk CSV Export**: Export multiple records at once from any list view |
| `perf: cache invalidation now uses LRU` | Response times for cached data improved by up to 40% |
| `chore: upgrade lodash 4.17.19→4.17.21` | Updated lodash dependency (security patch) |
| `refactor: split auth module` | (internal only — omit from user-facing notes) |
| `BREAKING: remove deprecated /v1/users endpoint` | ⚠️ **Breaking**: The `/v1/users` endpoint has been removed. Use `/v2/users` instead. |

**Rules:**
- `feat:` → New Features section
- `fix:` → Bug Fixes section
- `perf:` → Improvements section
- `chore:` / `refactor:` / `test:` / `ci:` → Internal section (or omit for user-facing)
- `BREAKING` or `!` suffix → Breaking Changes section, always at top

---

## Example

**Input:**
```
Version: v3.1.0
Changes:
- feat: add webhook support for payment events
- feat: dark mode for dashboard
- fix: CSV export missing last row
- fix: login loop on Safari when cookies disabled  
- perf: dashboard loads 3x faster with new caching
- chore: update dependencies
- BREAKING: removed /api/v1/charges, use /api/v2/charges
Audience: Mixed (developers + non-technical users)
```

**Output:**

```markdown
## [v3.1.0] — April 26, 2026

### 💥 Breaking Changes
> ⚠️ Action required before upgrading.

- **Charges API v1 removed**: The `/api/v1/charges` endpoint has been permanently
  removed. Please migrate all requests to `/api/v2/charges` before upgrading.
  [Migration guide →](#)

---

### 🚀 New Features

- **Webhook Support for Payments**: Receive real-time notifications for payment
  events (created, updated, failed, refunded) directly to your endpoint.
  Configure webhooks in Settings → Integrations.

- **Dashboard Dark Mode**: The dashboard now supports dark mode. Toggle it in
  your account preferences or it will follow your system setting automatically.

---

### 🐛 Bug Fixes

- Fixed a bug where CSV exports were silently dropping the last row of data.
- Resolved a login redirect loop affecting Safari users with cookies disabled.

---

### ⚡ Performance Improvements

- Dashboard initial load is now **3× faster** thanks to a new server-side
  caching layer. Large accounts will see the biggest improvement.

---

### 🔧 Internal Changes

- Dependency updates and security patches applied.

---

### 📦 Full Changelog
[v3.0.0...v3.1.0](https://github.com/user/repo/compare/v3.0.0...v3.1.0)
```

---

## Quality checklist

- [ ] Breaking changes are at the top, never buried
- [ ] Each feature note explains the user benefit, not just what changed technically
- [ ] Bug fixes describe the symptom, not the code fix
- [ ] Version number and date are present
- [ ] Changelog diff link is included if repo URL was provided
- [ ] `chore`/`refactor`/`test` commits are in Internal section or omitted from user-facing
- [ ] Migration instructions exist for every breaking change
- [ ] Tone matches the requested audience (technical vs. end-user)
