# /style

A Claude Code skill for controlling how Claude writes — not just what it says.

```
/style set t v=brief voice=torres +persist
```

Four composable layers. Works in any project, any session.

---

## Install

```bash
git clone https://github.com/leeorlandi/claude-style-skill ~/.claude/skills/style
```

Or one-liner:

```bash
curl -fsSL https://raw.githubusercontent.com/leeorlandi/claude-style-skill/main/install.sh | bash
```

Requires [Claude Code](https://claude.ai/code).

---

## The model

```
Final Style = Base Tone + Verbosity + Voice + Modifiers
```

Each layer is independent. Stack them in any combination.

---

## Base tones

Pick one. Controls register, structure, and formality.

| Shorthand | Name | What it does |
|---|---|---|
| `d` | default | Balanced, no strong personality |
| `di` | direct | Short sentences, no hedging, facts only |
| `w` | warm | Conversational, acknowledges the person |
| `f` | formal | Professional register, no contractions |
| `t` | techwriter | Neutral narrator, declarative, lead with the point |
| `n` | nerdy | Enthusiastic, precise, likes the internals |
| `cy` | cynical | Skeptical framing, dry, blunt about tradeoffs |

## Verbosity

| Value | Meaning |
|---|---|
| `v=brief` | Key points only |
| `v=normal` | Default (omit to use this) |
| `v=full` | Full detail, nuance, caveats |

## Voice overlay

Voices control rhythm and word choice — layered on top of tone, not replacing it.

```bash
/style set voice=torres           # apply a voice
/style set t v=brief voice=torres # tone + verbosity + voice together
/style voice list                  # see installed voices
/style voice show torres           # inspect a voice profile
/style voice add                   # build a new voice from writing samples
/style voice remove torres         # delete a voice
```

One voice is bundled: **`torres`** — modeled on Teresa Torres. Practitioner-teacher register, punchy sentences, honest about tradeoffs.

> **Custom voices:** `/style voice add` walks you through an interactive workflow. Give it URLs or paste writing samples — it synthesizes a voice profile from the actual observed patterns. Good source material: long-form essays, blog posts, interviews. 600+ words per piece, 3–5 pieces minimum.

## Modifiers

Stack as many as you want. Order doesn't matter.

| Modifier | Effect |
|---|---|
| `+warm` / `-warm` | More or less relational warmth |
| `+bullets` | Prefer bullets and headers |
| `+prose` | Prefer prose paragraphs |
| `+emoji` / `-emoji` | Allow or suppress emoji |
| `+flat` | Flat declarative — no exclamation points |
| `+persist` | Hold this style for the rest of the session |

---

## Commands

```bash
/style show                    # print the active style
/style set <params>            # apply a style
/style reset                   # back to defaults
/style voice list              # list installed voices
/style voice show <name>       # inspect a voice profile
/style voice add [name]        # create a voice from writing samples
/style voice remove <name>     # delete a voice
```

---

## Examples

```bash
/style set di                          # direct, normal verbosity
/style set t v=brief                   # techwriter, brief
/style set t v=brief +persist          # same, held for the session
/style set t v=brief voice=torres      # techwriter + torres voice
/style set w v=full +emoji             # warm, full detail, emoji on
/style set cy +flat -emoji             # cynical, flat, no emoji
/style reset                           # back to defaults
```

---

## How layering works

Base tone wins at the structural level. Voice wins at the sentence level. They don't fight — they compose.

`base=techwriter voice=torres` → structured, declarative, lead-with-the-point responses, but with Torres's punchy rhythm and honest tradeoff language instead of flat generic narration.

`+persist` is session-only — it holds the style through the current conversation but doesn't survive a new session.

---

## File structure

```
style/
├── SKILL.md            ← skill entrypoint (Claude Code reads this)
├── _style_defs.md      ← tones, verbosity, modifiers, parsing rules
├── install.sh          ← install script
└── voices/
    ├── _index.md       ← voice registry
    ├── torres.md       ← bundled voice profile
    └── README.md       ← voice system guide
```

---

## Uninstall

```bash
rm -rf ~/.claude/skills/style
```

---

## License

MIT
