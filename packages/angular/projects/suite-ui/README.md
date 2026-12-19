# @tomasakko/suite-ui-angular

The app suite's Angular components (first taken from Dragon These Dungeons). Built from the specs in
`specs/components/`; styled only with `@tomasakko/suite-tokens` variables, so they follow the app's theme.

```bash
npm ci
npx ng build suite-ui              # → dist/suite-ui
npx ng test suite-ui --watch=false
npx prettier --check projects
```

Components: `suite-modal-dialog`, `suite-confirm-dialog` + `ConfirmService`, `suite-dropdown-picker`,
`suite-file-button`, `suite-theme-menu` + `ThemeService` / `provideSuiteThemes()`. See the root README for installing.
