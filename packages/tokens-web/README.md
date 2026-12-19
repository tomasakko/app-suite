# @tomasakko/suite-tokens

App suite design tokens for any web app. Generated from `tokens/` (don't edit `css/`, `scss/`, `js/`).

- `css/all.css`: base scales + every theme. `css/tokens.css` (base) and `css/<theme>.css` to pick.
  Grey sits on `:root`; every theme answers to `<html data-theme="<id>">`.
- `scss/_tokens.scss`, `scss/_<theme>.scss`: the same as SCSS variables.
- `js/`: ES modules with CSS-ready strings: `import { spaceMd, themes } from '@tomasakko/suite-tokens'`.
- `base/base.css` (hand-written): body colours and fonts, headings, `.icon`, `.visually-hidden`, the cyber background.
