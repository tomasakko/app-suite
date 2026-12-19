# Button

**Purpose:** actions. One primary button per view; the rest secondary or plain.

**Variants:** primary (filled), secondary (outlined), plain (text), danger (destructive, filled `color.danger`), icon button (44×44 touch target).

**API:** `label`, `icon`, `variant`, `disabled`, `pressed` (toggle buttons, `aria-pressed`), event `clicked`.

**States:** hover (brighter), pressed, focus ring (2px `color.focus`), disabled (`opacity.disabled`).

**Tokens:** primary `color.accent` / `color.on-accent`; secondary edge `border.strong` (cyber) or `color.accent`; height `size.button-height`; text `font.text`, `font.size.md-plus`, semibold.

**Per theme:** cyber: `cut.md` clipped corners. Rounded themes: pill (`radius.pill`).

**Accessibility:** a real button element / widget; icon-only buttons need a label (tooltip + accessible name); min 44×44 touch target.

**Status:** Flutter via `SuiteTheme` (`FilledButton`, `OutlinedButton` themed). Angular: to do (Dragon These Dungeons' dialog buttons are the starting point).
