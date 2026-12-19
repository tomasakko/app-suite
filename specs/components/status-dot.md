# Status dot

**Purpose:** a tiny glowing dot that shows a state at a glance: connected, live, failed, off. Always next to text that says the same thing.

**API**
- Inputs: `color` (semantic: `color.gain` ok/live, `color.warning` problem, `color.text-muted` off), `size` (default `size.dot`).

**Tokens:** `size.dot`, `blur.dot`.

**Accessibility:** decorative; the text beside it carries the meaning.

**Status:** Flutter `SuiteStatusDot`. Angular: to do.
