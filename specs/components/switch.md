# Switch

**Purpose:** turn one setting on or off right away, e.g. a price alert or "steady buying". Not for a choice between named options (use a segmented control or choice chips).

**Anatomy:** a small track with a thumb that sits left (off) or right (on), inside a 44 px touch target.

**API**
- Inputs: `value`, `semanticLabel` (what it turns on, e.g. "Alert SOL above €160"), disabled when there is no change handler.
- Events: `changed(value)`.

**States:** on, off, focus (keyboard: Space / Enter flip it), disabled (`opacity.disabled`).

**Tokens:** off track `color.surface-solid` with a `color.field-border` edge and a `color.text-muted` thumb; on track `color.highlight` with a `color.accent` edge and thumb; `size.switch-width` × `size.switch-height` track, `size.switch-thumb`, `size.touch-target`, `motion.duration.fast`. Cyber: `cut.sm` track, glowing thumb (`shadow.glow-accent`).

**Per theme:** cyber clipped corners; rounded themes pill track and round thumb.

**Accessibility:** exposed as a toggle with its label and state; state never relies on colour alone (the thumb moves).

**Status:** Flutter `SuiteSwitch` (from Crippled Toe's alerts). Angular: to do.
