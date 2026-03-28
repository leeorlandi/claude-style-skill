# /style — Claude Code Style Skill

A global Claude Code skill for managing response style across four composable layers: base tone, verbosity, voice overlay, and modifiers.

```
Final Style = Base Tone + Verbosity + Voice + Modifiers
```

Works in any Claude Code session, in any project.

---

## Requirements

- [Claude Code](https://claude.ai/code) CLI

---

## Install

```bash
git clone https://github.com/leeorlandi/claude-style-skill ~/.claude/skills/style
```

Or with the install script:

```bash
curl -fsSL https://raw.githubusercontent.com/leeorlandi/claude-style-skill/main/install.sh | bash
```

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

## Base tones

| Shorthand | Name | Description |
|---|---|---|
| `d` | default | Balanced, moderate structure, no strong personality |
| `di` | direct | Short sentences, no hedging, facts only |
| `w` | warm | Conversational, relational, acknowledges the person |
| `f` | formal | Professional register, no contractions |
| `t` | techwriter | Neutral narrator, declarative, lead with the point |
| `n` | nerdy | Enthusiastic about depth, precise, likes the internals |
| `cy` | cynical | Skeptical framing, dry humor, blunt about tradeoffs |

## Verbosity

| Value | Meaning |
|---|---|
| `v=brief` | Key points only |
| `v=normal` | Default coverage |
| `v=full` | Full detail, nuance, caveats |

## Modifiers (stackable)

`+warm` `-warm` `+bullets` `+prose` `+emoji` `-emoji` `+flat` `+persist`

---

## Examples

```
/style set t v=brief
/style set t v=brief voice=torres +persist
/style set cy +flat -emoji
/style set w v=full +emoji
/style show
/style reset
```

---

## Voice overlay

Voices control rhythm, word choice, and personality — layered on top of base tone, not replacing it.

One voice is bundled: `torres` (Teresa Torres — practitioner-teacher, honest about tradeoffs, punchy sentences).

```
/style set voice=torres
/style voice show torres
/style voice list
```

### Adding a custom voice

```
/style voice add
```

Starts an interactive workflow: provide URLs or pasted writing samples, and the skill synthesizes a voice profile from observed patterns. See [`voices/README.md`](voices/README.md) for details.

---

## How layering works

- **Base tone** wins on macro structure — register, formality, organization
- **Voice** wins on micro style — word choice, sentence rhythm, personality
- **Modifiers** make targeted adjustments on top

## `+persist`

Holds the active style for the rest of the current session. Session-only — does not persist across conversations.

---

## Uninstall

```bash
rm -rf ~/.claude/skills/style
```

---

## File structure

```
style/
├── SKILL.md            # Skill entrypoint
├── _style_defs.md      # Tones, verbosity, modifiers, parsing rules, defaults
├── install.sh          # Install script
└── voices/
    ├── _index.md       # Voice registry
    ├── torres.md       # Bundled Teresa Torres voice profile
    └── README.md       # Voice system user guide
```
