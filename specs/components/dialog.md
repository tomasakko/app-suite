# Dialog and confirm dialog

**Purpose:** a centred modal form for a short task (rename, upload, confirm a removal). Confirm dialog: a yes/no question asked from code.

**Anatomy:** scrim; panel with a heading bar; projected content (fields, text); action row right-aligned: Cancel, optional secondary, primary.

**API**
- Dialog inputs: `heading` (required), `submitLabel` = "OK", `cancelLabel` = "Cancel" (none leaves out the button; Escape still cancels), `secondaryLabel` (optional middle button, e.g. "Don't save").
- Dialog events: `submitted`, `cancelled`, `secondary`.
- Confirm service: `ask(message, confirmLabel = "Remove") → Promise<boolean>`; `choose({ message, confirmLabel, heading = "Are you sure?", secondaryLabel }) → Promise<'confirm' | 'secondary' | 'cancel'>`. A new question cancels the open one. The app puts one confirm dialog in its shell.

**States:** Enter submits (it's a form); Escape cancels; buttons hover brighter and show a focus ring.

**Tokens:** `color.scrim`; `color.surface` (body), `color.bg` (frame and heading bar, plain buttons), `color.highlight` (primary button), `color.field` / `color.field-text` (text fields), `color.text`; `radius.panel` (dialog), `radius.pill` (buttons), `shadow.float`; `font.heading` (heading), `font.text`.

**Per theme:** rounded themes as above. Cyber: `cut.lg` corners instead of `radius.panel`, `border.hairline` edge, primary button `color.accent` on `color.on-accent` (follow-up for the Angular version).

**Accessibility:** `role="dialog"`, `aria-modal="true"`, labelled by the heading. Focus ring 2px `color.text`.

**Status:** Angular `<suite-modal-dialog>`, `<suite-confirm-dialog>`, `ConfirmService` (from Dragon These Dungeons). Flutter: to do (use `showDialog` with `SuitePanel`).
