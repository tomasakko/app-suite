# Text field

**Purpose:** single-line text and number input.

**Anatomy:** label above, field, optional hint or error below.

**API:** `label`, `value`, `placeholder`, `hint`, `error`, `disabled`, events `changed`, `submitted`.

**States:** focus (edge `color.focus`), error (edge and text `color.error`), disabled.

**Tokens:** `color.field`, `color.field-text`, `color.field-border`, `color.placeholder`, `radius.md`; rounded themes add `shadow.inset-field` (web).

**Accessibility:** the label is tied to the field; errors are announced (`aria-describedby` / Flutter `errorText`).

**Status:** Flutter via `SuiteTheme` (`InputDecorationTheme`). Angular: to do (Dragon These Dungeons' `.ui-panel-form` fields are the starting point).
