import { DOCUMENT } from '@angular/common';
import { InjectionToken, Provider, Service, effect, inject, signal } from '@angular/core';

export interface SuiteTheme {
  /** The `data-theme` value on <html>; the suite's CSS themes answer to it. */
  readonly id: string;
  readonly name: string;
  /** Swatch colours shown in the theme menu: background, surface, highlight. */
  readonly swatch: readonly [string, string, string];
}

/** The suite's themes. The colours themselves come from `@tomasakko/suite-tokens/css/all.css`. */
export const SUITE_THEMES: readonly SuiteTheme[] = [
  { id: 'grey', name: 'Grey', swatch: ['#2d2d2d', '#626262', '#929292'] },
  { id: 'bordeaux', name: 'Bordeaux', swatch: ['#2a1418', '#5e2a33', '#8e4350'] },
  { id: 'dark-blue', name: 'Dark blue', swatch: ['#121b2c', '#28395a', '#45608f'] },
  { id: 'cyber', name: 'Cyber', swatch: ['#020615', '#151b2b', '#00e5ff'] },
];

export interface SuiteThemeConfig {
  /** The themes this app offers, in menu order. */
  readonly themes: readonly SuiteTheme[];
  /** Used when nothing (or an unknown id) is stored. */
  readonly defaultId: string;
  /** localStorage key. Use the same one in index.html's early theme script. */
  readonly storageKey: string;
}

export const SUITE_THEME_CONFIG = new InjectionToken<SuiteThemeConfig>('SUITE_THEME_CONFIG', {
  factory: () => ({ themes: SUITE_THEMES, defaultId: 'grey', storageKey: 'suite-theme' }),
});

/** Picks which themes an app offers, its default and where the choice is stored. */
export function provideSuiteThemes(config: Partial<SuiteThemeConfig>): Provider {
  return {
    provide: SUITE_THEME_CONFIG,
    useValue: { themes: SUITE_THEMES, defaultId: 'grey', storageKey: 'suite-theme', ...config },
  };
}

/** The colour theme, set as `data-theme` on <html> and remembered across reloads. */
@Service()
export class ThemeService {
  private readonly config = inject(SUITE_THEME_CONFIG);
  private readonly document = inject(DOCUMENT);

  readonly themes = this.config.themes;
  readonly themeId = signal(this.read());

  constructor() {
    effect(() => {
      const id = this.themeId();
      this.document.documentElement.dataset['theme'] = id;
      try {
        globalThis.localStorage?.setItem(this.config.storageKey, id);
      } catch {
        // Storage is full or blocked; the theme just won't survive a reload.
      }
    });
  }

  set(id: string): void {
    if (this.isKnown(id)) {
      this.themeId.set(id);
    }
  }

  private isKnown(id: string | null | undefined): id is string {
    return !!id && this.themes.some((theme) => theme.id === id);
  }

  private read(): string {
    try {
      const stored = globalThis.localStorage?.getItem(this.config.storageKey);
      if (this.isKnown(stored)) {
        return stored;
      }
    } catch {
      // No storage (SSR, private mode): use the default.
    }
    return this.config.defaultId;
  }
}
