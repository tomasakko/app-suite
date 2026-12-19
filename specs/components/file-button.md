# File button

**Purpose:** a button that opens the file chooser (upload a map image, import a file).

**Anatomy:** a visually hidden native file input and a label styled as one of three variants: text button, icon-only button (label becomes the tooltip), or link (underlined text + optional icon).

**API**
- Inputs: `label` (required), `icon` (Material Symbols name; makes it icon-only unless `link`), `link`, `accept` = `image/*`.
- Events: `fileSelected(file)`. The input resets after each pick, so the same file can be picked again.

**States:** hover (icon variant: `rgb(255 255 255 / 12%)` overlay), focus ring when the hidden input has keyboard focus.

**Tokens:** inherits text colour; icon button 44×44 (`size.touch-target`), `radius.md`.

**Accessibility:** the native input stays focusable and labelled; icon-only variant keeps a visually hidden label.

**Status:** Angular `<suite-file-button>` (from Dragon These Dungeons; needs `.icon` and `.visually-hidden` from `base/base.css`). Flutter: to do (with `file_picker`, when an app needs it).
