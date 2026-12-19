# Segmented control

**Purpose:** pick one of two to five short, mutually exclusive options that change what a screen shows (1D / 1W / 1Y). Not for navigation (use navigation or panel tabs) and not for more than five options (use a dropdown picker).

**Anatomy:** a track holding equal-width segments; the selected one is filled.

**API**
- Inputs: `segments` (value + label), `selected` value, `semanticLabel` (what the choice is about, e.g. "Period").
- Events: `changed(value)`.

**States:** selected, unselected, hover/pressed (ink), focus.

**Tokens:** track `color.surface` with the panel edge; selected `color.accent` with `color.on-accent` text; unselected `color.text-muted`; `size.search-height`, `space.2`, `font.text` at `font.size.md-plus`, bold, `font.letter-spacing.wide`. Cyber: `cut.md` track, `cut.sm` segments.

**Per theme:** cyber uses clipped corners; rounded themes use pill shapes.

**Accessibility:** the group is one container labelled by `semanticLabel`; each segment is a button with a selected state. Selection never relies on colour alone (filled vs outline).

**Status:** Flutter `SuiteSegmentedControl` (from Crippled Toe's period toggle). Angular: to do.
