---
name: newsletter-generator
description: >
  Generates complete, publication-ready newsletters from a topic, audience description,
  and tone preference. Use this skill whenever the user asks to "write a newsletter",
  "create a newsletter", "draft a newsletter issue", "write an email newsletter", or
  mentions "subscribers", "weekly digest", "monthly roundup", or wants to send
  regular updates to a list. Also trigger when the user pastes bullet points or
  notes and says "turn this into a newsletter". Always use this skill — do not
  attempt to write newsletters without it.
---

# Newsletter Generator

Produces a complete, formatted newsletter ready to copy into any email platform
(Mailchimp, Beehiiv, Substack, ConvertKit, etc.).

---

## Input the user should provide

Ask for anything missing before generating:

| Field | Required | Example |
|---|---|---|
| **Topic / this issue's focus** | Yes | "AI tools for indie developers" |
| **Audience** | Yes | "Early-stage startup founders, non-technical" |
| **Tone** | Yes | "Conversational and witty" / "Professional and concise" |
| **Newsletter name** | No | "The Stack" — defaults to generic if omitted |
| **Sections wanted** | No | User can list or leave to you |
| **CTA (call to action)** | No | "Reply with your thoughts" / "Click to read more" |
| **Length** | No | Short (~300 words) / Medium (~600) / Long (~1000+) |
| **Raw notes / bullet points** | No | Paste anything to build from |

If the user provides raw notes, build the newsletter **from those notes first**, 
then supplement with relevant context.

---

## Output format

Always produce the newsletter in this exact structure:

```
SUBJECT LINE: [3–7 word punchy subject line]
PREVIEW TEXT: [40–90 char preview that teases without spoiling]

---

[NEWSLETTER NAME] — [Issue label or date, e.g. "Issue #12 · April 2026"]

👋 OPENING (2–3 sentences)
Warm, personal hook that speaks directly to the reader. Reference a shared 
pain point, trend, or moment relevant to this audience.

---

[SECTION 1 HEADING]
Body copy. 2–4 short paragraphs. Use plain language. No jargon unless 
audience is technical. Each paragraph max 3 sentences.

---

[SECTION 2 HEADING] (if applicable)
...

---

💡 QUICK TAKEAWAY / TL;DR
One sentence that distills the whole issue.

---

[CTA BLOCK]
Clear single call to action. One ask only.

---

✌️ SIGN-OFF
Short, warm closing. 1–2 sentences max.
[Author name or "The [Newsletter Name] Team"]

---
UNSUBSCRIBE NOTE: [Placeholder text for unsubscribe link]
```

---

## Tone guide

| Tone input | What it means |
|---|---|
| Conversational | First person, contractions, occasional humor, short sentences |
| Professional | Third person ok, no slang, structured paragraphs |
| Witty | Light sarcasm, pop culture refs ok, punchy phrasing |
| Inspirational | Story-driven, emotional hooks, forward-looking |
| Technical | Precise language, can use jargon, include code snippets if relevant |

---

## Example

**Input:**
```
Topic: 5 Claude AI skills developers should know about
Audience: Developers who use Claude daily
Tone: Conversational and practical
Newsletter name: DevPulse
CTA: Download the skill files
```

**Output:**
```
SUBJECT LINE: 5 Claude skills you're not using yet
PREVIEW TEXT: These .skill files will change how you prompt forever.

---

DevPulse — Issue #8 · April 2026

👋 Hey,

If you've been using Claude the same way for the last six months, 
this one's for you. There's a whole layer of Claude most developers 
haven't touched yet — and it's called Skills.

---

🧠 WHAT ARE CLAUDE SKILLS?

Skills are installable prompt packages — like plugins, but for Claude's 
brain. You drop in a .skill file and Claude suddenly knows exactly how to 
handle a specific task: writing API docs, generating release notes, 
building newsletters (meta, I know).

They're reusable, shareable, and they make your Claude outputs 
dramatically more consistent.

---

🔧 THE 5 SKILLS WORTH INSTALLING RIGHT NOW

1. API Docs Writer — paste a function, get clean docs
2. Newsletter Generator — topic in, formatted issue out
3. How-To Tutorial Writer — step-by-step guides on demand
4. README Generator — never stare at a blank README again
5. Release Notes Writer — ship faster, communicate better

Each one takes under 30 seconds to install.

---

💡 TL;DR
Skills = reusable Claude superpowers. Install once, use forever.

---

📥 DOWNLOAD ALL 5 SKILLS FREE
[Download the skill pack →]

---

See you next week,
The DevPulse Team

---
UNSUBSCRIBE NOTE: You're receiving this because you subscribed at devpulse.dev. 
[Unsubscribe]
```

---

## Quality checklist before outputting

- [ ] Subject line is under 7 words and creates curiosity
- [ ] Preview text doesn't repeat the subject line
- [ ] Opening speaks directly to the reader ("you", "your")
- [ ] No section is longer than 4 short paragraphs
- [ ] Exactly one CTA — not two, not zero
- [ ] Tone matches what was requested throughout
- [ ] Sign-off feels human, not corporate

## Rules

- Always include a subject line and preview text — never skip them.
- Use exactly one CTA. Never two, never zero.
- Match the requested tone throughout — do not drift.
- Preview text must not repeat the subject line word for word.
- Sign-off must feel human. Never end with a corporate closing.
- Never exceed 4 short paragraphs in any single section.
