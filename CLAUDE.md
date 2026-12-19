# CLAUDE.md: App suite

Toma's shared design system for every app (Dragon These Dungeons in Angular, Crippled Toe in Flutter,
later others in React, Vue, ...). Read README.md for the layout. Created 19 Dec 2026.

## Rules

- `tokens/` is the single source of truth. Never edit generated files (`packages/tokens-web/css|scss|js`,
  `packages/flutter/suite_tokens/lib/`, `packages/flutter/suite_ui/lib/src/theme/suite_colors.dart`):
  edit tokens or `tools/tokens/`, then run `npm run tokens` and commit the output.
- Every theme defines the same 27 semantic colours plus `font.heading` and `font.text`. Components use
  only those (plus base scales), never palette colours, so they work in every theme.
- Write or update the spec in `specs/components/` before building a component, and tick its status.
- Share tokens and specs across frameworks; share components only within one framework.
- Apps keep app-specific widgets (maps, coin rows, charts) to themselves.
- Keep everything free: installs come from this public repo (git deps for Flutter, release tarballs for npm).
- Don't break the apps: bump versions and tag a release; apps move to a new tag on purpose.
- Communicate in English. PRs merge automatically once CI is green.
