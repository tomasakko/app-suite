# Dropdown picker

**Purpose:** pick one item from a short list (maps, projects) where each item can also be removed.

**Anatomy:** a summary row with the current label; a scrolling list (max 50% of the viewport): per item a pick button (label + optional badge) and a Remove button; a note when empty or locked.

**API**
- Inputs: `items` (`{ id, label, badgeLabel? }[]`), `currentId`, `label`, `ariaLabel` = "Choose an item", `emptyText` = "Nothing to choose", `removeLabel` = "Remove " (prefix for each Remove button's accessible name), `locked` (only the current item usable, nothing removable), `lockedNote`.
- Events: `selected(id)`, `removed({ id, name })`.

**States:** open / closed (closes on outside click); current item bold with `aria-current="true"`; locked disables the other items and all Remove buttons.

**Tokens:** today system colours (`Canvas` / `CanvasText`); move to `color.surface`, `color.text`, `color.highlight` (current), `radius.md` when it gets its visual design.

**Accessibility:** wrapped in a `nav` with `ariaLabel`; every Remove button is named "Remove <item>".

**Status:** Angular `<suite-dropdown-picker>` (from Dragon These Dungeons). Flutter: to do.
