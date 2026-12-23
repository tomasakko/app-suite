# App suite

The shared design system for all of Toma's apps. Every app in the suite looks and behaves
like part of one family, whatever framework it's built in.

| App | Framework | Theme(s) | Repo |
|---|---|---|---|
| Dragon These Dungeons | Angular | grey (default), bordeaux, dark-blue | [`tomasakko/Dragon-deez-Dungeons`](https://github.com/tomasakko/Dragon-deez-Dungeons) |
| Crippled Toe | Flutter | cyber | [`tomasakko/crippled-toe`](https://github.com/tomasakko/crippled-toe) |

## How it fits together

```
tokens/              ONE source of truth: DTCG design tokens (base scales + one file per theme)
   │  npm run tokens (Style Dictionary 5)
   ├─► packages/tokens-web/            @tomasakko/suite-tokens   CSS vars, SCSS, ES modules + base.css   → any web app
   └─► packages/flutter/suite_tokens/  suite_tokens              typed Dart constants                     → any Flutter app
specs/components/    framework-neutral component specs (API, states, tokens, a11y, status)
   ├─► packages/angular/               @tomasakko/suite-ui-angular  Angular components  (from Dragon These Dungeons)
   ├─► packages/flutter/suite_ui/      suite_ui                     Flutter components  (from Crippled Toe)
   └─► later: packages/react/, packages/vue/, ... built from the same specs and tokens-web
```

- **Tokens are shared by every framework.** Components only use the 27 semantic colours and the
  `font.heading` / `font.text` tokens of a theme, so any component works in any theme.
- **Components are shared per framework.** A new Angular app reuses the Angular library, a new
  Flutter app the Flutter library. A new framework gets its own library, built from `specs/`.
- **No direct component sharing between frameworks**, only tokens and specs.

## Using it in an app

All installs come straight from this public repo, free, no registry account needed.

### Flutter

```yaml
# pubspec.yaml
dependencies:
  suite_ui:
    git:
      url: https://github.com/tomasakko/app-suite.git
      path: packages/flutter/suite_ui
      ref: v0.6.0
```

```dart
import 'package:suite_ui/suite_ui.dart'; // also exports suite_tokens

MaterialApp(
  theme: SuiteTheme.cyber(), // or .grey(), .bordeaux(), .darkBlue(), .forId(id)
  builder: (context, child) => SuiteBackground(child: child!),
);
// In widgets: SuiteColors.of(context).gain, SuiteStyle.of(context).panelShape(), SuitePanel(...)
```

The app bundles the fonts its theme uses (cyber: Silkscreen + Chakra Petch; the others: Kiwi Maru)
under those family names.

### Angular (and any other web app)

Each release attaches the npm packages as tarballs:

```bash
npm i https://github.com/tomasakko/app-suite/releases/download/v0.6.0/tomasakko-suite-tokens-0.6.0.tgz
npm i https://github.com/tomasakko/app-suite/releases/download/v0.6.0/tomasakko-suite-ui-angular-0.6.0.tgz  # Angular only
```

```css
/* styles.css */
@import '@tomasakko/suite-tokens/css/all.css';   /* base scales + every theme (html[data-theme]) */
@import '@tomasakko/suite-tokens/base/base.css'; /* body, headings, .icon, .visually-hidden, cyber rays */
```

```ts
import { ConfirmDialog, ThemeMenu, provideSuiteThemes } from '@tomasakko/suite-ui-angular';
// app.config.ts: provideSuiteThemes({ themes: SUITE_THEMES.slice(0, 3), storageKey: 'my-app-theme' })
```

React, Vue, Svelte, ...: use `@tomasakko/suite-tokens` (CSS variables, or `import { themes } from '@tomasakko/suite-tokens'`
for values in JS) until that framework has its own component library here.

## Working on the suite

| Task | Command |
|---|---|
| Rebuild tokens after editing `tokens/` (needs Node 22 and Flutter on PATH, and `flutter pub get` once in each `packages/flutter/*`) | `npm ci && npm run tokens` |
| Flutter packages | `cd packages/flutter/suite_ui && flutter pub get && flutter analyze && flutter test` |
| Angular library | `cd packages/angular && npm ci && npx ng build suite-ui && npx ng test suite-ui --watch=false` |

Generated files are committed (so git installs need no build step); CI fails when they're out of date.

### Releasing

1. Bump `version` in `packages/tokens-web/package.json`, `packages/angular/projects/suite-ui/package.json`
   and both `pubspec.yaml` files (keep them in step).
2. Merge to `main`. The `release` workflow sees a version without a release, creates the tag
   `v<version>` and a GitHub Release with the npm tarballs attached. Flutter apps point `ref:` at the new tag.

### Adding an app to the suite

1. Pick a theme (or add one: a new `tokens/themes/<id>.tokens.json` with the same 27 colours + 2 fonts,
   added to `themes` in `tools/tokens/config.mjs`).
2. Install the packages for its framework (above). Add it to the table at the top.

### Adding a framework

1. Create `packages/<framework>/` with a library that reads `@tomasakko/suite-tokens` (web) or generate
   a new token output in `tools/tokens/config.mjs`.
2. Build components from `specs/components/`, add a CI job, and add a column to the status table in `specs/README.md`.
