# Badge

**Purpose:** a short upper-case label for a state or category: "POSITIVE", "MIXED", "LIVE", "SOON".

**Anatomy:** tinted shape, optional leading item (e.g. a status dot), label.

**API**
- Inputs: `label`, `color` (semantic, default `color.accent`), `leading`.

**Tokens:** fill at `opacity.coin-tint-fill`, edge at `opacity.coin-tint-edge` of the colour; `font.text` at `font.size.xs`, bold, `font.letter-spacing.wide`; `space.4` / `space.1`. Cyber: `cut.sm`.

**Per theme:** cyber clipped corners; rounded themes pill.

**Accessibility:** the label is text, so meaning never relies on colour.

**Status:** Flutter `SuiteBadge`. Angular: to do.
