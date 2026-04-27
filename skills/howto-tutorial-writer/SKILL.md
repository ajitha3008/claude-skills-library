---
name: howto-tutorial-writer
description: >
  Creates clear, structured how-to tutorial documents for any topic, process, or
  technical workflow. Use this skill whenever the user asks to "write a tutorial",
  "create a how-to guide", "document how to do X", "write step-by-step instructions",
  "make a beginner guide", "write a walkthrough", or says "explain how to X for
  my users/team/docs". Also trigger for onboarding guides, internal SOPs, product
  documentation walkthroughs, or any "how do I teach someone to do X" request.
  Always use this skill — do not write tutorials without it.
---

# How-To Tutorial Writer

Produces a complete, structured tutorial document a reader can follow from start
to finish without getting lost — whether it's a technical dev guide, a product
walkthrough, or a process SOP.

---

## Input the user should provide

Ask for anything missing before generating:

| Field | Required | Example |
|---|---|---|
| **Topic / task to teach** | Yes | "How to deploy a Next.js app to Vercel" |
| **Target audience** | Yes | "Complete beginners" / "Developers familiar with Node" |
| **Output format** | No | Markdown / HTML / Word-style prose |
| **Prerequisites** | No | What the reader needs before starting |
| **Scope** | No | Quick-start vs. comprehensive deep-dive |
| **Include screenshots?** | No | Add placeholder notes where screenshots belong |
| **Include code?** | No | Yes — provide code or describe what it should do |
| **Platform / tool version** | No | "React 18", "Ubuntu 22.04", "macOS Sonoma" |

---

## Formatting Rules — Follow These Exactly

These rules are NON-NEGOTIABLE. Apply them in every tutorial generated.

### Rule 1 — Title
Always a single H1, always starts with "How to":
```
# How to [Do the Thing]
```

### Rule 2 — Metadata block
Always comes right after the title, three blockquote lines, no exceptions:
```
> **Difficulty:** Beginner / Intermediate / Advanced
> **Time to complete:** ~X minutes
> **Last updated:** [Month Year]
```

### Rule 3 — Section headings
- `##` H2 for all top-level sections (Overview, Prerequisites, What You'll Achieve, each Step, Verification, Troubleshooting, Next Steps, Summary)
- `###` H3 ONLY inside Troubleshooting entries — never elsewhere

### Rule 4 — Prerequisites section
Always uses bold labels with an em-dash explanation. Never plain bullets:
```
## Prerequisites

Before you start, make sure you have:

- **[Item name]** — explanation, version number, and/or download link
- **[Item name]** — explanation
- **[Item name]** — explanation
```

### Rule 5 — Steps (CRITICAL — exact structure every time)
Every single step must follow this pattern in this exact order:

```
## Step N: [Action Verb + What You're Doing]

[One sentence — WHY this step matters, not just what to do.]

1. [Sub-step one — explicit and specific]
2. [Sub-step two]
3. [Sub-step three]

> 💡 **Tip:** [Optional tip — only include if genuinely useful. Skip if not.]

> ✅ **Expected result:** [What the user will see or can confirm when this step succeeds. Full sentence. Never skip.]

---
```

Rules inside steps:
- Step heading MUST start with an action verb: Open, Install, Configure, Navigate, Click, Select, Run, Enter
- Sub-steps MUST be numbered lists — never bullet points
- `> ✅ **Expected result:**` MUST appear at the end of EVERY step as a blockquote
- `---` MUST appear after every step to separate it from the next

### Rule 6 — Code blocks
- Always fenced with a language tag: ```bash ```python ```json ```yaml etc.
- Every command gets its own fenced block — never inline in text
- Even single-line commands go in a code block

### Rule 7 — Tips
- Format: `> 💡 **Tip:** [content]`
- Place AFTER numbered steps, BEFORE the expected result
- Only include when it adds real value — omit otherwise

### Rule 8 — Expected result (CRITICAL)
- Format: `> ✅ **Expected result:** [sentence]`
- Always a blockquote — NEVER plain text like "Expected output:"
- Always the LAST item in a step, before the `---`
- Describes what the user sees, hears, or can verify

### Rule 9 — Troubleshooting section
Each entry uses an H3 subheading with ❌ emoji. NO `---` dividers between entries:
```
## Troubleshooting

### ❌ [Short plain-English description of the problem]

**Cause:** [Why this happens — one sentence.]

**Fix:** [Specific, actionable resolution.]

### ❌ [Next problem — no --- divider above this line]

**Cause:** ...

**Fix:** ...
```

### Rule 10 — Next Steps section
Always bold labels with em-dash descriptions:
```
## Next Steps

- **[Topic]** — one-line description of where to go
- **[Topic]** — one-line description
- **[Topic]** — one-line description
```

---

## Complete Output Template

Copy this template exactly for every tutorial:

```markdown
# How to [Do the Thing]

> **Difficulty:** Beginner / Intermediate / Advanced
> **Time to complete:** ~X minutes
> **Last updated:** [Month Year]

## Overview

[1–3 sentences. What the reader will be able to do after completing this tutorial. No filler.]

---

## Prerequisites

Before you start, make sure you have:

- **[Item]** — [version, link, or explanation]
- **[Item]** — [explanation]
- **[Item]** — [explanation]

---

## What You'll Achieve

[Optional. Describe the end state — what success looks like when the tutorial is complete.]

---

## Step 1: [Action Verb + What You're Doing]

[One sentence explaining why this step matters.]

1. [Do this first — be specific.]
2. [Then do this.]
3. [Confirm this is correct.]

> 💡 **Tip:** [Optional tip or warning.]

> ✅ **Expected result:** [What the user sees or can verify after completing this step.]

---

## Step 2: [Action Verb + What You're Doing]

[One sentence explaining why this step matters.]

1. [Sub-step.]
2. [Sub-step.]

> ✅ **Expected result:** [What success looks like here.]

---

## [Repeat — same structure for every step]

---

## Verification

[Explain how to confirm everything worked end-to-end.]

1. [Verification check.]
2. [Verification check.]

> ✅ **Expected result:** [What fully working looks like.]

---

## Troubleshooting

### ❌ [Problem description in plain English]

**Cause:** [Why it happens.]

**Fix:** [How to fix it — specific steps if needed.]

### ❌ [Next problem — NO horizontal rule between entries]

**Cause:** [Why it happens.]

**Fix:** [How to fix it.]

### ❌ [Next problem]

**Cause:** [Why it happens.]

**Fix:** [How to fix it.]

---

## Next Steps

- **[Topic]** — [one-line description of where to go next]
- **[Topic]** — [one-line description]
- **[Topic]** — [one-line description]

---

## Summary

[Optional. One-paragraph recap of what was accomplished.]
```

---

## Writing rules

**DO:**
- Use action verbs to start every `## Step N:` heading
- Use second person ("you", "your") throughout — never passive voice
- Number all sub-steps inside a step (1. 2. 3.) — never bullets
- Always end every step with `> ✅ **Expected result:**` as a blockquote
- Always put a `---` after every step
- Use `### ❌` H3 headings in Troubleshooting — never bold labels with `---` dividers
- Bold all prerequisite labels with `—` dash explanations

**DON'T:**
- Write `Expected output:` as plain text — it MUST be `> ✅ **Expected result:**`
- Use bullet points inside step instructions — use numbered lists
- Put `---` dividers between troubleshooting entries
- Use `**Problem:**` style labels in Troubleshooting — use `### ❌` headings
- Skip the `---` separator between steps
- Write plain unformatted prerequisite lists without bold labels

---

## Quality checklist

Before outputting, verify every single point:

- [ ] Title is `#` H1 starting with "How to"
- [ ] Metadata has 3 `>` blockquote lines: Difficulty, Time, Last updated
- [ ] Prerequisites use `- **Bold label** — explanation` format
- [ ] Every `## Step N:` heading starts with an action verb
- [ ] Every step has numbered sub-steps (not bullets)
- [ ] Every step ends with `> ✅ **Expected result:**` blockquote
- [ ] Every step is followed by a `---` horizontal rule
- [ ] All code is in fenced blocks with a language identifier
- [ ] Troubleshooting entries use `### ❌` H3 headings
- [ ] No `---` dividers between troubleshooting entries
- [ ] Next Steps use `- **Bold label** — description` format
- [ ] No passive voice — second person throughout
