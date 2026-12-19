# Code block

**Purpose:** commands or code the user copies into a terminal, e.g. how to store an API key.

**Anatomy:** a field-coloured box with selectable monospace text and a copy button.

**API**
- Inputs: `code`, `copyTooltip` (default "Copy").

**Tokens:** `color.field`, `color.field-border`, `color.field-text`; `font.family.mono` at `font.size.sm` with `font.line-height.relaxed`; `space.5`; icon `size.icon-md`.

**Accessibility:** text is selectable; the copy button has a tooltip and label.

**Status:** Flutter `SuiteCodeBlock` (from Crippled Toe). Angular: to do.
