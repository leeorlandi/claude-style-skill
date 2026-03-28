---
name: style
description: Manage response style — set tone, verbosity, voice overlay, and modifiers. Use /style show, /style set <params>, /style reset, /style voice list|show|add|remove.
tools: Read, Write, Glob, WebFetch
disable-model-invocation: true
---

# /style

Manage the active response style across four composable layers:

```
Final Style = Base Tone + Verbosity + Voice + Modifiers
```

Definitions for all parameters live in `<base_dir>/_style_defs.md`.

> **Path resolution:** Claude Code injects the skill install path at the start of every invocation as `Base directory for this skill: <path>`. All file paths in this document use `<base_dir>` to refer to that injected value. Resolve it before accessing any voice or definition files.

---

## Usage

```
/style show
/style set <params>
/style reset
/style voice list
/style voice show <name>
/style voice add [name]
/style voice remove <name>
```

---

## Quick Reference

### Base tones (pick one)

| Shorthand | Name | Description |
|---|---|---|
| `d` | default | Balanced, moderate structure, no strong personality |
| `di` | direct | Short sentences, no hedging, action-forward, facts only |
| `w` | warm | Conversational, relational, acknowledges the person |
| `f` | formal | Structured vocabulary, professional register, no contractions |
| `t` | techwriter | Neutral narrator, declarative, active voice, lead with the point |
| `n` | nerdy | Enthusiastic about depth, precise, likes the internals |
| `cy` | cynical | Skeptical framing, dry humor, blunt about tradeoffs |

### Verbosity (pick one)

| Value | Meaning |
|---|---|
| `v=brief` | Key points only, compress aggressively |
| `v=normal` | Default coverage (default) |
| `v=full` | Full detail, nuance, caveats, and alternatives |

### Voice overlay

| Value | Meaning |
|---|---|
| `voice=<name>` | Apply voice profile from `voices/<name>.md` |
| `voice=none` | No voice overlay (default) |

### Modifiers (stackable)

| Modifier | Effect |
|---|---|
| `+warm` | More relational acknowledgment |
| `-warm` | Less personal warmth |
| `+bullets` | Prefer bullets and headers |
| `+prose` | Prefer prose paragraphs |
| `+emoji` | Allow relevant emoji |
| `-emoji` | No emoji |
| `+flat` | Flat declarative presentation, no exclamation points |
| `+persist` | Hold style for the rest of this session |

---

## Command Behavior

### `/style show`

Read the current active style and print a one-line summary in this format:

```
Active: base=techwriter, v=brief, voice=torres, persist=yes
```

If no voice is active, show `voice=none`. If no style has been set, show all defaults:

```
Active: base=default, v=normal, voice=none, persist=no
```

### `/style set <params>`

Parse `$ARGUMENTS` (everything after `set`) using the parsing rules in `_style_defs.md`.

Steps:
1. Parse each space-separated token against the parsing rules
2. Apply the resolved parameters immediately
3. If `+persist` is present, hold this style as the session style for all subsequent responses
4. Confirm with a concise success line:

```
✓ Style: base=techwriter, v=brief, voice=torres [persisted]
```

If a `voice=<name>` param is included, read `<base_dir>/voices/<name>.md` to confirm the voice exists before applying.

### `/style reset`

Clear all active style state, including any persisted style. Restore all parameters to defaults. Confirm:

```
✓ Style reset to defaults.
```

### `/style voice list`

Read `<base_dir>/voices/_index.md` and print each installed voice with its one-line description. Format as a clean table or list.

### `/style voice show <name>`

Read `<base_dir>/voices/<name>.md`. Print a concise summary covering:
- Core identity (2–3 sentences)
- Key sentence patterns
- What to use and avoid (vocabulary)
- What breaks this voice (anti-patterns)

Do not dump the raw file verbatim unless the user explicitly asks for the full profile.

### `/style voice add [name]`

Interactive workflow for creating a custom voice profile from real source material.

**Step 1 — Name**
If no name was provided with the command, ask:
> "What should this voice be called? (used in `voice=<name>`)"

The name becomes the filename slug and the `voice=` value.

**Step 2 — Source material**
Ask the user to provide source material. Guide them clearly:
> "Provide source material for this voice — one or more of:
> - A website URL (e.g. someone's blog or publication home)
> - One or more specific article or post URLs
> - Writing samples pasted directly in chat
>
> Recommend 3–5 substantial pieces, roughly 600+ words each. Long-form essays and articles work best. Nav pages, bios, and bullet summaries do not."

**Step 3 — Fetch or read**
- For URLs, use WebFetch to retrieve the content
- For a website homepage, identify and fetch representative long-form pieces rather than nav or blurb content
- For pasted text, read it directly from the conversation

**Step 4 — Synthesize**
Analyze the actual observed writing patterns. Focus on:
- Sentence length and rhythm
- How pieces open and close
- Vocabulary tendencies — specific words and phrases used or avoided
- How certainty and uncertainty are expressed
- How tradeoffs are named
- Repeated structural constructs
- What makes this voice distinctly non-generic
- What would immediately break the illusion

Do not record generic writing advice. Only record patterns that are observable and distinctive.

**Step 5 — Write the profile**
Write the synthesized profile to `<base_dir>/voices/<name>.md` using this structure:

```
---
name: <slug>
display: <Full Name or Title>
source: <URL(s) or "pasted text">
created: <YYYY-MM-DD>
---

## Voice Profile: <Display Name>

### Core identity
### Sentence patterns
### Vocabulary
### Structure
### Tone markers
### Characteristic constructs
### Anti-patterns (what breaks this voice)
```

**Step 6 — Register the voice**
Read `<base_dir>/voices/_index.md`. Append a new row for the voice:

```
| `<name>` | <Display Name> | <one-line description> |
```

Write the updated file back.

**Step 7 — Confirm**
```
✓ Voice '<name>' added. Use with /style set voice=<name>
```

### `/style voice remove <name>`

Before deleting, ask for explicit confirmation:

> "This will permanently delete the voice profile for '<name>' and remove it from the voice registry. This cannot be undone. Delete it? (yes/no)"

On confirmation:
1. Delete `<base_dir>/voices/<name>.md`
2. Read `<base_dir>/voices/_index.md`, remove the row for `<name>`, write the file back
3. Confirm: `✓ Voice '<name>' removed.`

On anything other than a clear yes, cancel and confirm: `Cancelled. No changes made.`

---

## Layering Rules

- **Base tone** controls macro-level structure: register, formality, organizational conventions
- **Voice** controls micro-level style: word choice, sentence rhythm, personality
- **Verbosity** controls amount of detail independent of tone or voice
- **Modifiers** make targeted adjustments on top of everything else

When voice and base tone conflict:
- Voice wins at the sentence level
- Base tone wins at the structural level

Example: `base=techwriter voice=torres` produces structured, declarative, lead-with-the-point responses — but with Torres's punchy sentence rhythm and honest tradeoff language instead of flat generic narration.

---

## Examples

```
/style show
# Active: base=default, v=normal, voice=none, persist=no

/style set di
# ✓ Style: base=direct, v=normal, voice=none

/style set t v=brief
# ✓ Style: base=techwriter, v=brief, voice=none

/style set t v=brief voice=torres +persist
# ✓ Style: base=techwriter, v=brief, voice=torres [persisted]

/style set w v=full +emoji
# ✓ Style: base=warm, v=full, voice=none, +emoji

/style set cy +flat -emoji
# ✓ Style: base=cynical, v=normal, voice=none, +flat, -emoji

/style reset
# ✓ Style reset to defaults.

/style voice list
/style voice show torres
/style voice add
/style voice add myvoice
/style voice remove torres
```
