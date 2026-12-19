# Message panel

**Purpose:** a whole-area message for empty, setup and error states: "Your wallet is empty", "Connect Bitvavo", "Can't load your portfolio". Not for a one-line hint (use notice) or a choice that blocks the user (use a dialog).

**Anatomy:** a panel with an optional icon and heading in a row, body text, optional extra content, then up to two buttons.

**API**
- Inputs: `title`, `body`, `icon`, `iconColor` (semantic; default accent), extra content, `primaryLabel`, `secondaryLabel`.
- Events: `primary`, `secondary`.

**Tokens:** the panel's tokens; heading `font.heading` at `font.size.lg` in `color.accent`; body `color.text-secondary` with `font.line-height.relaxed`; icon `size.icon-lg`; gaps `space.4` / `space.6`.

**Per theme:** follows panel and button.

**Accessibility:** heading first, then text, then buttons in reading order. The icon is decorative; the heading carries the meaning.

**Status:** Flutter `SuiteMessagePanel` (from Crippled Toe's `MessagePanel`). Angular: to do.
