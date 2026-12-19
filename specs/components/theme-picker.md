# Theme picker

**Purpose:** lets the user pick the app's colour theme, and remembers it.

**Anatomy:** a palette icon button; a menu with one row per theme: a round swatch (bg, surface, highlight), the name, a check on the current one.

**API**
- Config (per app): `themes` (which suite themes the app offers, in order), `defaultId`, `storageKey`.
- State: `themeId` (current), `set(id)` (unknown ids are ignored).
- Applying a theme sets `data-theme="<id>"` on `<html>` (web) or swaps `ThemeData` (Flutter). The web app also applies the stored theme in an inline script in `index.html` before the app starts, so the page doesn't flash.

**States:** menu open / closed; closes on outside click and Escape. The current theme row is `aria-pressed="true"` and shows a check.

**Tokens:** `color.bg` (menu), `color.surface` (menu border, row hover), `color.text`, `radius.panel`, `shadow.popover`.

**Accessibility:** the button has the label "Theme"; the menu is a `group` labelled "Theme"; rows are buttons with `aria-pressed`. Swatches are decorative (`aria-hidden`).

**Status:** Angular `ThemeService` + `<suite-theme-menu>` (from Dragon These Dungeons). Flutter: `SuiteTheme.forId(id)` builds the theme; no picker widget yet.
