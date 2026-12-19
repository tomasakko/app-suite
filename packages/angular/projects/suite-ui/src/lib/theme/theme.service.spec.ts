import { TestBed } from '@angular/core/testing';
import { DOCUMENT } from '@angular/common';
import { SUITE_THEMES, ThemeService, provideSuiteThemes } from './theme.service';
import { ThemeMenu } from './theme-menu';

describe('ThemeService', () => {
  beforeEach(() => localStorage.clear());

  it('applies and remembers the picked theme', () => {
    const service = TestBed.inject(ThemeService);
    TestBed.tick();
    const html = TestBed.inject(DOCUMENT).documentElement;
    expect(html.dataset['theme']).toBe('grey');

    service.set('cyber');
    TestBed.tick();
    expect(html.dataset['theme']).toBe('cyber');
    expect(localStorage.getItem('suite-theme')).toBe('cyber');
  });

  it('ignores unknown ids and reads the stored theme on start', () => {
    localStorage.setItem('my-app-theme', 'bordeaux');
    TestBed.configureTestingModule({
      providers: [
        provideSuiteThemes({ themes: SUITE_THEMES.slice(0, 3), storageKey: 'my-app-theme' }),
      ],
    });
    const service = TestBed.inject(ThemeService);
    expect(service.themeId()).toBe('bordeaux');
    service.set('cyber'); // not offered by this app
    expect(service.themeId()).toBe('bordeaux');
  });
});

describe('ThemeMenu', () => {
  it('lists the themes and marks the current one', async () => {
    const fixture = TestBed.createComponent(ThemeMenu);
    await fixture.whenStable();
    const buttons = [...(fixture.nativeElement as HTMLElement).querySelectorAll('.menu button')];
    expect(buttons.map((b) => b.querySelector('.name')?.textContent)).toEqual([
      'Grey',
      'Bordeaux',
      'Dark blue',
      'Cyber',
    ]);
    expect(buttons[0].getAttribute('aria-pressed')).toBe('true');

    (buttons[3] as HTMLButtonElement).click();
    await fixture.whenStable();
    expect(buttons[3].getAttribute('aria-pressed')).toBe('true');
  });
});
