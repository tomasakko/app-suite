# Panel

**Purpose:** the basic container for grouped content: cards, list rows, sheets, side panels.

**Anatomy:** a filled shape with optional edge and padding around a child.

**API**
- Inputs: `child`/content, `padding` = `space.6`, `tint` (optional brand colour, e.g. a coin's: fill at `opacity.coin-tint-fill` (16%), edge at `opacity.coin-tint-edge` (55%)).

**Tokens:** `color.surface`; cyber: `cut.lg`, `border.hairline`; rounded themes: `radius.panel`, `shadow.inset-panel` (web only; Flutter has no inset shadow).

**Per theme:** cyber clips the top-right and bottom-left corners at 45° and is translucent over the light rays; rounded themes have 10px rounded corners on a solid surface.

**Accessibility:** purely visual; content keeps its own semantics. Text on `color.surface` must meet 4.5:1 in every theme.

**Status:** Flutter `SuitePanel` (from Crippled Toe's `CyberPanel`), shape from `SuiteStyle.panelShape()`. Angular: to do (a `suite-panel` component or a `.suite-panel` class).
