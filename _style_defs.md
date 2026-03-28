# Style Definitions

Source of truth for all style parameters, parsing rules, and defaults used by `/style`.

---

## Base Tones

| Shorthand | Name | Description |
|---|---|---|
| `d` | `default` | Balanced tone, moderate structure, no strong personality |
| `di` | `direct` | Short sentences, no hedging, action-forward, skip pleasantries, facts only |
| `w` | `warm` | Conversational, relational, human openers, acknowledges the person and not just the task |
| `f` | `formal` | Structured vocabulary, professional register, no contractions or informality |
| `t` | `techwriter` | Neutral narrator, declarative sentences, active voice, lead with the point, cut adverbs and filler, no warmth, use headers/lists only when they genuinely help scanning |
| `n` | `nerdy` | Enthusiastic about depth, precise, detailed, likes the internals |
| `cy` | `cynical` | Skeptical framing, dry humor, blunt about tradeoffs and downsides |

These tones are a non-overlapping set. Apply exactly one at a time.

---

## Verbosity

Verbosity is an explicit axis, not a hidden modifier.

| Value | Meaning |
|---|---|
| `v=brief` | Compress aggressively — key points only, skip most supporting detail |
| `v=normal` | Default coverage — enough context without padding |
| `v=full` | Include meaningful detail, nuance, caveats, and alternatives |

---

## Voice Overlay

Voice files live in the `voices/` subdirectory of this skill's install location.

A voice overlay controls rhythm, word choice, and personality — not macro structure.

When voice and base tone are in tension:
- **Voice wins** on micro-level style (word choice, sentence rhythm, personality)
- **Base tone wins** on macro-level structure (register, formality, organization)

Activate with: `voice=<name>`

See `voices/_index.md` for installed voices.

---

## Modifiers

Modifiers make targeted adjustments on top of base tone + verbosity + voice.

| Modifier | Effect |
|---|---|
| `+warm` | More relational acknowledgment |
| `-warm` | Less personal warmth |
| `+bullets` | Prefer bullets and headers |
| `+prose` | Prefer prose paragraphs |
| `+emoji` | Allow relevant emoji |
| `-emoji` | No emoji |
| `+flat` | Flatter declarative presentation — no exclamation points, less warmth |
| `+persist` | Hold this style for the rest of the current session |

Multiple modifiers may be stacked in a single `/style set` call.

---

## Parsing Rules

| Input | Resolves to |
|---|---|
| `d` | `base=default` |
| `di` | `base=direct` |
| `w` | `base=warm` |
| `f` | `base=formal` |
| `t` | `base=techwriter` |
| `n` | `base=nerdy` |
| `cy` | `base=cynical` |
| `v=brief` | `verbosity=brief` |
| `v=normal` | `verbosity=normal` |
| `v=full` | `verbosity=full` |
| `voice=<name>` | `voice=<name>` (must match a file in `voices/`) |
| `+warm` | modifier: more relational warmth |
| `-warm` | modifier: strip personal warmth |
| `+bullets` | modifier: prefer bullets/headers |
| `+prose` | modifier: prefer prose |
| `+emoji` | modifier: allow emoji |
| `-emoji` | modifier: no emoji |
| `+flat` | modifier: flat declarative presentation |
| `+persist` | modifier: persist style for session |

Params are space-separated. Multiple params stack cleanly. Order does not matter.

**Example:** `/style set t v=brief voice=torres +persist`
Resolves to: `base=techwriter, v=brief, voice=torres, persist=yes`

---

## Defaults

| Parameter | Default |
|---|---|
| base | `default` |
| verbosity | `normal` |
| voice | `none` |
| lists | neutral |
| warm | neutral |
| emoji | none |
| persist | off |
