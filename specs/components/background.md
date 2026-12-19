# Background

**Purpose:** what's painted behind every screen.

**Per theme:** cyber: `gradient.background` (160°, `#061033` → `#030a22` → `#01040f`) with thin light rays from the top-left corner (`effect.rays-beams`, `effect.rays-glow`, faded by `effect.rays-fade`), no grid. Rounded themes: flat `color.bg`.

**Accessibility:** decorative; never put information in it. Respect reduced motion if it ever animates.

**Status:** Flutter `SuiteBackground` (+ `LightRaysPainter`). Web: `base/base.css` paints it on `body`.
