# Contributing

Thanks for your interest in improving these skills. This guide covers how to add new skills, improve existing ones, and submit changes.

## Quick start

1. Fork the repo
2. Create a feature branch (`feat/new-skill-name` or `fix/skill-name-issue`)
3. Make your changes
4. Run `./validate-skills.sh` to check your changes against the spec
5. Open a PR

## Adding a new skill

1. Create a new folder under `skills/` with a lowercase hyphenated name matching the skill's `name` field.
2. Add a `SKILL.md` file with YAML frontmatter.

Minimum frontmatter:

```
---
name: my-new-skill
description: >
  One or two sentences explaining what the skill does and when to use it. Include specific trigger phrases the user might say, like "write a newsletter about", "document this function", or "generate a README". The first word of the description should be a verb or action.
---
```

3. Write the skill body. Skills in this repo follow this structure:

```
# Skill Name

## Input the user should provide
[Table of required and optional inputs]

## Formatting Rules
[Numbered rules covering exact output format]

## Complete Output Template
[Fenced code block showing the exact output structure]

## Writing rules
[DO and DON'T lists covering non-negotiables]

## Quality checklist
[Checkbox list to verify before outputting]
```

4. Keep `SKILL.md` under 500 lines. Move reference material to `skills/my-new-skill/references/`.
5. If the skill has templates or assets, put them in `skills/my-new-skill/assets/`.
6. If the skill runs shell scripts, put them in `skills/my-new-skill/scripts/`.

## Improving an existing skill

- Keep the YAML frontmatter `name` field matching the folder name.
- Do not break the skill's trigger phrases in the `description`. Others rely on them.
- If you change the output format, update the formatting rules and output template sections.
- Test the skill in your own Claude project before opening a PR.

## Style rules

These rules apply to every skill in the repo:

- Short sentences. No em dashes. No semicolons.
- Never use: "leverage" (as a verb), "deep dive", "unlock", "game-changer", "groundbreaking"
- Formatting rules sections use numbered rules, not bullets
- Quality checklist at the bottom uses `- [ ]` checkboxes
- Every skill states the exact output format in a fenced template block
- Rules sections use "always" and "never" phrasing for non-negotiables

## Naming conventions

- Folder name = YAML `name` field = lowercase, hyphen-separated, no spaces
- Skill names read as noun-verb or noun phrases describing the output (`api-docs-writer`, not `writing-api-docs`)
- Keep names short. Three words max where possible.

## Testing locally

Copy your skill into Claude's skill directory:

```bash
cp -r skills/my-new-skill ~/.claude/skills/
```

Then trigger it in a new Claude conversation with the phrases listed in the description. Confirm:

- Claude picks up the skill on the trigger phrase
- Inputs are collected correctly before generating
- Output matches the template in the skill
- Formatting rules are applied correctly

## Submitting a PR

- Title: `feat: add [skill-name]` or `fix: [skill-name] [brief description]`
- Body: describe what changed and why, include sample input and output if relevant
- Link any related issue

Questions? Open a GitHub issue.
