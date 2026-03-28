# Voice Profiles

Voices are style overlays that control rhythm, word choice, and personality. They work on top of — not instead of — a base tone.

---

## What voices are

A voice profile captures the micro-level writing patterns of a specific person or style: how they open sentences, what words they reach for, how they handle uncertainty and tradeoffs, what makes them sound distinctly non-generic. The profile is instruction-oriented so Claude can apply it as a prompt fragment rather than as abstract advice.

Voices do **not** control macro structure, register, or formality. That is the job of the base tone.

---

## How voice layers with base tone

Final Style = Base Tone + Verbosity + Voice + Modifiers

When voice and base tone pull in different directions:
- **Voice wins** on micro-level style — word choice, sentence rhythm, personality
- **Base tone wins** on macro-level structure — register, formality, organization

Example: `base=techwriter voice=torres` produces structured, declarative, lead-with-the-point output — but with Torres's characteristic punchy sentences and honest tradeoff language instead of flat generic narration.

---

## Bundled voice: torres

`torres` is based on Teresa Torres's practitioner-teacher writing style. She opens with real friction, uses short punchy sentences for emphasis, names tradeoffs directly, and writes to practitioners rather than observers.

Activate with: `/style set voice=torres`

---

## Activating a voice

```
/style set voice=torres
/style set techwriter voice=torres v=brief +persist
```

Show the active style at any time:

```
/style show
```

---

## Listing and inspecting voices

```
/style voice list
/style voice show torres
```

`voice list` reads `_index.md` and prints each installed voice with its one-line description.

`voice show <name>` prints a concise summary of the voice — core identity and distinguishing patterns.

---

## Adding a custom voice

```
/style voice add
/style voice add myvoice
```

This starts an interactive workflow:

1. If no name is provided, Claude asks what to call the voice (the slug used in `voice=<name>`).
2. Claude asks for source material — one or more URLs or pasted writing samples.
3. Claude fetches or reads the material.
4. Claude synthesizes a voice profile from observed writing patterns.
5. The profile is written to `voices/<name>.md` inside the skill's install directory.
6. The voice is added to `voices/_index.md` inside the skill's install directory.
7. Claude confirms: `✓ Voice '<name>' added. Use with /style set voice=<name>`

### What source material works best

- 3 to 5 substantial samples, roughly 600+ words each
- Long-form writing: essays, articles, blog posts — not nav pages, bios, or bullet summaries
- Published work the person actually wrote, not summaries or paraphrases
- Specific article URLs work better than a homepage URL alone

The profile captures observed patterns, not genre conventions. Generic writing advice will not survive the synthesis step — only patterns that are distinctively non-generic get recorded.

---

## Removing a voice

```
/style voice remove torres
```

Claude will ask for confirmation before deleting. Deletion removes `voices/<name>.md` and the corresponding row in `_index.md`. This cannot be undone.

---

## Editing profiles manually

Voice profiles are plain markdown files with YAML frontmatter. You can open any file in the `voices/` directory inside your skill install location and edit it directly. The format is documented in each file's sections. Changes take effect on the next `/style set voice=<name>` call.

---

## How `+persist` works

`+persist` holds the active style for the rest of the current session:

```
/style set t voice=torres v=brief +persist
```

This is **session-only** — it does not write to disk and does not carry over to future conversations. Use `/style reset` to clear it within the current session.
