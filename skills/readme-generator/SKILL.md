---
name: readme-generator
description: >
  Generates a complete, professional README.md for any software project from a
  description, repo structure, or code snippet. Use this skill whenever the user
  asks to "write a README", "generate a README", "create a README.md", "document
  my project", or pastes code/a repo structure and says "write docs for this" or
  "help me with the README". Also trigger when the user says their README is empty,
  outdated, or bad and needs a rewrite. Always use this skill for README tasks —
  never attempt without it.
---

# README Generator

Produces a complete GitHub-ready README.md that makes developers immediately
understand what a project is, why it matters, and how to use it.

---

## Input the user should provide

Ask for anything missing before generating:

| Field | Required | Example |
|---|---|---|
| **Project name** | Yes | "Turboqueue" |
| **What it does** | Yes | "A lightweight job queue for Node.js" |
| **Tech stack / language** | Yes | "Node.js, Redis, TypeScript" |
| **Install method** | No | npm, pip, cargo, brew, docker, manual |
| **Basic usage example** | No | Paste a code snippet or describe it |
| **Repo URL / author** | No | For badges and links |
| **License** | No | MIT, Apache 2.0, etc. — defaults to MIT |
| **Features list** | No | Bullet points or freeform |
| **Badges wanted** | No | npm version, build status, license, etc. |
| **Contributing / docs link** | No | Link to CONTRIBUTING.md or docs site |

---

## Output structure

```markdown
<div align="center">

# Project Name

Short tagline — one punchy sentence that sells the project.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/npm/v/package-name)](https://npmjs.com/package/package-name)
[![Build](https://img.shields.io/github/actions/workflow/status/user/repo/ci.yml)](...)

</div>

---

## What is [Project Name]?

2–3 sentences. Lead with the problem it solves, then the solution.
No feature lists here — save those for the Features section.

## ✨ Features

- **Feature name** — one-line explanation
- **Feature name** — one-line explanation
- **Feature name** — one-line explanation

## 📦 Installation

[Install instructions — tabbed by platform/method if multiple]

```bash
npm install package-name
# or
yarn add package-name
```

## 🚀 Quick Start

The fastest path from zero to working. Minimal code, maximum clarity.

```language
// Show the most common use case in ~10 lines or fewer
```

## 📖 Usage

[More complete examples — at least 2–3 common scenarios]

### Basic example
```language
code here
```

### Advanced example
```language
code here
```

## ⚙️ Configuration

[Options table if applicable]

| Option | Type | Default | Description |
|---|---|---|---|
| `option` | `string` | `"default"` | What it does |

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.

1. Fork the repo
2. Create a feature branch (`git checkout -b feat/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feat/amazing-feature`)
5. Open a Pull Request

## 📄 License

[License name] — see [LICENSE](LICENSE) for details.

---

<div align="center">Made with ❤️ by [Author/Org]</div>
```

---

## Badge reference

Use these badge templates (fill in the blanks):

```markdown
<!-- NPM -->
[![npm version](https://img.shields.io/npm/v/PACKAGE)](https://www.npmjs.com/package/PACKAGE)
[![npm downloads](https://img.shields.io/npm/dm/PACKAGE)](https://www.npmjs.com/package/PACKAGE)

<!-- PyPI -->
[![PyPI version](https://img.shields.io/pypi/v/PACKAGE)](https://pypi.org/project/PACKAGE)

<!-- GitHub -->
[![GitHub stars](https://img.shields.io/github/stars/USER/REPO)](https://github.com/USER/REPO)
[![Issues](https://img.shields.io/github/issues/USER/REPO)](https://github.com/USER/REPO/issues)

<!-- License -->
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

<!-- Build -->
[![CI](https://github.com/USER/REPO/actions/workflows/ci.yml/badge.svg)](...)
```

---

## Example

**Input:**
```
Project: FastQueue
What it does: Lightweight background job queue for Node.js using Redis
Stack: Node.js, TypeScript, Redis
Install: npm
License: MIT
Features: simple API, retries, scheduled jobs, TypeScript support
```

**Output:**

```markdown
<div align="center">

# FastQueue

The simplest background job queue for Node.js — powered by Redis.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![npm version](https://img.shields.io/npm/v/fastqueue)](https://www.npmjs.com/package/fastqueue)

</div>

---

## What is FastQueue?

Managing background jobs in Node.js shouldn't require a framework.
FastQueue gives you a dead-simple Redis-backed queue with retries,
scheduling, and full TypeScript support — in under 5 minutes.

## ✨ Features

- **Simple API** — add jobs in one line, process them in one callback
- **Automatic retries** — configurable retry count and backoff strategy
- **Scheduled jobs** — run jobs at a specific time or with a delay
- **TypeScript first** — full type safety out of the box
- **Zero config** — works with any Redis instance immediately

## 📦 Installation

```bash
npm install fastqueue
# requires Redis 6+
```

## 🚀 Quick Start

```typescript
import { Queue } from 'fastqueue';

const queue = new Queue('emails', { redis: { host: 'localhost' } });

// Add a job
await queue.add({ to: 'user@example.com', subject: 'Welcome!' });

// Process jobs
queue.process(async (job) => {
  await sendEmail(job.data);
});
```

## ⚙️ Configuration

| Option | Type | Default | Description |
|---|---|---|---|
| `concurrency` | `number` | `1` | Jobs processed in parallel |
| `attempts` | `number` | `3` | Max retry attempts on failure |
| `backoff` | `number` | `1000` | Milliseconds between retries |
| `delay` | `number` | `0` | Delay before first attempt (ms) |

## 🤝 Contributing

PRs are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## 📄 License

MIT — see [LICENSE](LICENSE) for details.

---
<div align="center">Made with ❤️ by the FastQueue team</div>
```

---

## Quality checklist

- [ ] Tagline is one sentence and sells the project
- [ ] "What is X" section leads with the problem, not features
- [ ] Installation is copy-paste ready (no ambiguity)
- [ ] Quick start shows working code in ≤10 lines
- [ ] At least 2 usage examples with real code
- [ ] Badges are included if repo/package info was provided
- [ ] Configuration table covers all major options
- [ ] Contributing section includes fork → PR steps
- [ ] License is specified

## Rules

- Always lead the "What is X" section with the problem, not a feature list.
- Installation must be copy-paste ready with no ambiguity.
- Quick start must show working code in 10 lines or fewer.
- Include badges only if repo or package info was provided.
- Never skip the contributing section — even a minimal fork-to-PR guide is enough.
- Configuration table must cover all major options when a config exists.
