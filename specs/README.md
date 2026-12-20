# Component specs

One framework-neutral spec per component. Every framework library builds its
version from the spec, so a button in an Angular app and a button in a Flutter
app behave the same and use the same tokens.

A spec says **what** a component is, not how one framework draws it:

- **Purpose**: when to use it (and when not).
- **Anatomy**: its parts.
- **API**: inputs and events, in neutral names (each library maps them to its own idiom: Angular `input()`/`output()`, Flutter constructor params and callbacks, React props).
- **States**: hover, focus, disabled, empty, locked, ...
- **Tokens**: only semantic tokens (`color.*` from `tokens/themes/`, `font.heading` / `font.text`) plus base scales (`space.*`, `radius.*`, `cut.*`, `shadow.*`). Never a palette colour, so every theme works.
- **Per theme**: what changes between the cyber theme and the rounded themes (grey, bordeaux, dark-blue).
- **Accessibility**: roles, labels, keyboard, contrast.
- **Status**: which libraries have it.

## Status

| Component | Spec | Angular (`@tomasakko/suite-ui-angular`) | Flutter (`suite_ui`) |
|---|---|---|---|
| Theme picker | [theme-picker.md](components/theme-picker.md) | ✅ `ThemeService`, `<suite-theme-menu>` | ✅ `SuiteTheme.forId()` (no picker widget yet) |
| Dialog + confirm | [dialog.md](components/dialog.md) | ✅ `<suite-modal-dialog>`, `<suite-confirm-dialog>`, `ConfirmService` | ⏳ |
| Dropdown picker | [dropdown-picker.md](components/dropdown-picker.md) | ✅ `<suite-dropdown-picker>` | ⏳ |
| File button | [file-button.md](components/file-button.md) | ✅ `<suite-file-button>` | ⏳ |
| Panel | [panel.md](components/panel.md) | ⏳ | ✅ `SuitePanel` |
| Background | [background.md](components/background.md) | ✅ `base/base.css` | ✅ `SuiteBackground` |
| Button | [button.md](components/button.md) | ⏳ | ✅ via `SuiteTheme` (Filled / Outlined) |
| Text field | [text-field.md](components/text-field.md) | ⏳ | ✅ via `SuiteTheme` (input decoration) |
| Navigation | [navigation.md](components/navigation.md) | ⏳ (in Dragon These Dungeons' shell) | ⏳ (in Crippled Toe's shell) |
| Search bar | [search-bar.md](components/search-bar.md) | ⏳ (in Dragon These Dungeons) | ⏳ |
| Panel tabs | [panel-tabs.md](components/panel-tabs.md) | ⏳ (in Dragon These Dungeons) | ⏳ |
| Segmented control | [segmented-control.md](components/segmented-control.md) | ⏳ | ✅ `SuiteSegmentedControl` |
| Message panel | [message-panel.md](components/message-panel.md) | ⏳ | ✅ `SuiteMessagePanel` |
| Code block | [code-block.md](components/code-block.md) | ⏳ | ✅ `SuiteCodeBlock` |
| Status dot | [status-dot.md](components/status-dot.md) | ⏳ | ✅ `SuiteStatusDot` |
| Badge | [badge.md](components/badge.md) | ⏳ | ✅ `SuiteBadge` |
| Notice | [notice.md](components/notice.md) | ⏳ | ✅ `SuiteNotice` |
| Icon button | [icon-button.md](components/icon-button.md) | ⏳ | ✅ `SuiteIconButton` |
| Sheet | [sheet.md](components/sheet.md) | ⏳ | ✅ `showSuiteSheet`, `SuiteSheetHeader` |
| Switch | [switch.md](components/switch.md) | ⏳ | ✅ `SuiteSwitch` |
| Choice chips | [choice-chips.md](components/choice-chips.md) | ⏳ | ✅ `SuiteChoiceChips` |

✅ in the library · ⏳ spec only (or still inside one app)

## Adding a component

1. Write the spec here first (copy the shape of an existing one).
2. Build it in the library of the framework where it's needed first, with tests.
3. Tick it in the table above. Another framework builds it from the same spec when one of its apps needs it.

Not shared on purpose: app-specific screens and widgets (Dragon These Dungeons' map, water,
statblocks, initiative tracker; Crippled Toe's coin rows, donut, P&L headline).
