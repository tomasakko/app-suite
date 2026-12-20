# Choice chips

**Purpose:** pick one of several short options that may wrap onto more lines: a coin, an amount (€25 / €50 / €100), a profile setting. For two to four equal options in one bar, use a segmented control.

**Anatomy:** a wrapping row of chips; the picked chip is filled and has a stronger edge.

**API**
- Inputs: `choices` (value + label + optional `tone`, e.g. a coin's brand colour), `selected` value (may be none), `semanticLabel` (what the choice is about, e.g. "Coin").
- Events: `changed(value)`.

**States:** selected, unselected, hover/pressed (ink), focus.

**Tokens:** unselected `color.surface-solid` with a `color.field-border` edge (or the tone at `opacity.coin-tint-edge`) and `color.text-secondary` text; selected fill is the tone (default `color.accent`) at `opacity.coin-tint-edge` with a strong edge in the tone and `color.text`; `size.touch-target` minimum, `space.3` gaps, `space.4` padding, `font.text` at `font.size.md-plus`, bold. Cyber: `cut.sm`.

**Per theme:** cyber clipped corners; rounded themes pills.

**Accessibility:** one container labelled by `semanticLabel`; each chip is a button with a selected state. Selection shows as fill and edge width, not colour alone.

**Status:** Flutter `SuiteChoiceChips` (from Crippled Toe's alerts and setup). Angular: to do.
