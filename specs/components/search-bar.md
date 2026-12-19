# Search bar

**Purpose:** search across an app's content from the header.

**Anatomy:** a pill field with a search icon, results dropdown grouped by type, keyboard selection.

**API:** `query`, `results` (`{ id, label, group, icon? }[]`), events `queryChange`, `picked(id)`.

**Tokens:** `color.surface` (pill), `color.text`, `color.placeholder`, `radius.pill`, `size.search-height`, `shadow.inset-pill` (rounded themes, web).

**Accessibility:** combobox pattern (`role="combobox"`, `aria-expanded`, `aria-activedescendant`); arrow keys move, Enter picks, Escape closes.

**Status:** inside Dragon These Dungeons (`suite/search`, tied to its search service). Extract with a results input instead of the app's service.
