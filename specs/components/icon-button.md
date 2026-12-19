# Icon button

**Purpose:** a square, icon-only action with a full touch target, e.g. "News" on a list row or "Close" on a sheet. Use a button with text when there is room for a label.

**Anatomy:** square control, icon, optional counter in the top-right corner.

**API**
- Inputs: `icon`, `label` (required: tooltip and screen-reader name), `count` (shown when above 0, capped at "9+"), `disabled`.
- Events: `pressed`.

**States:** hover and pressed (theme overlay), focus (theme focus ring), disabled (`color.text-muted` icon).

**Tokens:** size `size.touch-target`; icon `size.icon-lg`; fill `color.surface-solid`, icon `color.accent`; counter `color.accent-alt` with `color.on-accent` text in `font.text` at `font.size.xs` bold, offset `space.1`.

**Per theme:** cyber: clipped corners (`cut.md`) with the `border.strong` edge. Rounded themes: stadium shape, no edge.

**Accessibility:** `label` is the accessible name; the counter is decorative (say it in `label` when it matters).

**Status:** Flutter `SuiteIconButton`. Angular: to do.
