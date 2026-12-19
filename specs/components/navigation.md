# Navigation

**Purpose:** moving between an app's top-level sections.

**Variants:** bottom bar (phones, up to 5 items); side rail / sidebar (from 840px wide), collapsible to icons (`size.nav-width` / `size.nav-width-collapsed`).

**API:** `items` (`{ id, label, icon }`), `currentId`, `collapsed`, events `selected(id)`, `collapsedChange`.

**Tokens:** `color.nav`, `color.highlight` (active item), `color.accent` (active icon and label in cyber), `color.text-muted` (inactive), `size.nav-item-height`, `motion.duration.standard`.

**Accessibility:** a `nav` landmark; current item `aria-current="page"`; every item has a text label (also when collapsed: tooltip + accessible name).

**Status:** still inside the apps: Dragon These Dungeons `app-nav` (sidebar), Crippled Toe `AppShell` (bottom bar + rail). Extract when a second app of the same framework needs it.
