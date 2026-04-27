# Claude Skills Library for Developers

Five free Claude skills for developer writing workflows. Install once, use forever.

Built for developers who write the same API docs, READMEs, release notes, tutorials, and newsletters over and over. Each skill gives Claude the exact format, structure, and quality bar for that task — every time.

**Contributions welcome.** Found a way to improve a skill? [Open a PR](../../pulls). Run into a problem? [Open an issue](../../issues).

## What are Skills?

Skills are markdown files that give Claude specialised knowledge and workflows for specific tasks. When you install these, Claude recognises when you are working on a developer writing task and applies the right patterns, format rules, and output structure.

## How Skills Work Together

Each skill is independent. There is no shared voice file or foundation skill — each one works on its own from the inputs you provide.

```
┌─────────────────────────────────────────────────────────────┐
│                  Claude Skills Library                      │
│               Five standalone dev writing skills           │
└──────┬──────────┬──────────┬──────────┬──────────┬─────────┘
       │          │          │          │          │
       ▼          ▼          ▼          ▼          ▼
┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐
│newsletter│ │api-docs  │ │howto     │ │readme    │ │release   │
│generator │ │writer    │ │tutorial  │ │generator │ │notes     │
│          │ │          │ │writer    │ │          │ │writer    │
└──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘
```

See each skill's `SKILL.md` for trigger phrases, inputs, and output format.

## Available Skills

| Skill | Description |
| --- | --- |
| [newsletter-generator](skills/newsletter-generator) | Topic, audience, and tone to a complete newsletter issue. Subject line, preview text, sections, TL;DR, CTA, and sign-off. Works with Mailchimp, Beehiiv, Substack, and ConvertKit. |
| [api-docs-writer](skills/api-docs-writer) | Function signature, REST endpoint, or code snippet to professional API documentation. Supports Markdown reference, Python docstrings, JSDoc/TSDoc, and OpenAPI 3.0 YAML. Modelled on the Zoom Developer Docs style. |
| [howto-tutorial-writer](skills/howto-tutorial-writer) | Any process to a structured step-by-step tutorial. Includes difficulty level, time estimate, prerequisites, numbered steps with expected results, code blocks, troubleshooting, and next steps. |
| [readme-generator](skills/readme-generator) | Project name and description to a full GitHub-ready README. Includes badges, problem-first description, installation, quick start, usage examples, configuration table, and contributing guide. |
| [release-notes-writer](skills/release-notes-writer) | Commit log or PR list to polished release notes. Automatically sorts into New Features, Bug Fixes, Improvements, Breaking Changes, and Internal. Supports GitHub Markdown, Keep a Changelog, and plain-English formats. |

## Installation

### Option 1: Clone and copy

```bash
git clone https://github.com/ajitha3008/claude-skills-library.git
cp -r claude-skills-library/skills/* ~/.claude/skills/
```

### Option 2: Individual skill upload (Claude Desktop)

Download any skill folder, zip it, and upload via Customise skills in Claude.

```bash
cd claude-skills-library/skills
zip -r newsletter-generator.skill newsletter-generator
# Upload newsletter-generator.skill through Customise skills in the Claude app
```

### Option 3: Git submodule

```bash
git submodule add https://github.com/ajitha3008/claude-skills-library.git .agents/claude-skills-library
```

Then reference skills from `.agents/claude-skills-library/skills/`.

### Option 4: Fork and customise

Fork the repo, adjust any skill rules for your team's conventions, and clone your fork into your projects.

## Usage

Once installed, ask Claude to help with writing tasks and it will pick the right skill:

```
"Write a newsletter about our new API for developers" → newsletter-generator
"Document this function" → api-docs-writer
"Write a how-to guide for setting up Redis for beginners" → howto-tutorial-writer
"Generate a README for my rate limiter project" → readme-generator
"Turn these commits into release notes for v2.0.0" → release-notes-writer
```

## Skill Categories

### Content

- `newsletter-generator` — full newsletter issue from topic, audience, and tone

### Documentation

- `api-docs-writer` — REST endpoints, Python docstrings, JSDoc/TSDoc, OpenAPI YAML
- `howto-tutorial-writer` — step-by-step guides with troubleshooting
- `readme-generator` — GitHub README with badges and usage examples

### Release management

- `release-notes-writer` — changelog entries from commits or PR lists

## Contributing

PRs and issues welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on adding or improving skills.

Run `./validate-skills.sh` before submitting to check your skill against the spec.

## License

[MIT](LICENSE). Use these however you like.
