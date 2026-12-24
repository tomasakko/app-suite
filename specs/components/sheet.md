# Sheet

**Purpose:** extra detail for one item without leaving the screen, e.g. a coin's news. A bottom sheet on phones, a side panel on the right on desktop. Use a dialog for a decision instead.

**Anatomy:** scrim, the sheet (drag handle on phones), header (optional leading badge, title in `font.heading`, optional subtitle, close icon button), scrollable content.

**API**
- Open: `showSheet(content)`; resolves when it closes.
- Header inputs: `title`, `subtitle`, `leading`.

**States:** opening and closing slide in (`motion.duration.standard`, `motion.easing.standard`); closes on scrim tap, Escape, the close button, or a downward drag on phones.

**Tokens:** fill `color.surface-solid`, scrim `color.scrim`, title `color.accent`; drag handle `size.handle-width` × `size.handle-height` in `color.accent`; side panel width `size.side-panel` from `breakpoint.desktop` up; phones cap the height at 90% of the screen. Header padding `space.55` / `space.4` / `space.5`.

**Per theme:** cyber: clipped corners and the `border.strong` edge (left edge on desktop). Rounded themes: rounded top corners, no edge.

**Placement:** above everything, the app's navigation bar too. On desktop the content starts `space.6` from the top, where phones have the drag handle. The fill runs to the bottom edge of the screen, but the content stops above the system navigation bar.

**Accessibility:** modal (focus stays inside until closed); the title is a header; the close button is labelled.

**Status:** Flutter `showSuiteSheet` + `SuiteSheetHeader`. Angular: to do.
