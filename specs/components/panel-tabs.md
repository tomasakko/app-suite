# Panel tabs

**Purpose:** tabs on top of a docked panel (Dragon These Dungeons' tool panels).

**API:** `tabs` (`{ id, label }`), `activeId`, events `selected(id)`, `closed(id)`.

**Tokens:** `color.bg` (tab strip), `color.surface` (active tab), `radius.panel` (top corners), `size.tab-height`.

**Accessibility:** tablist pattern (`role="tablist"`, `tab`, `tabpanel`, arrow keys).

**Status:** inside Dragon These Dungeons (`suite/shell/panel-tabs`). Extract when another app needs it.
