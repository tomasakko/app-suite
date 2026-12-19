import { TestBed } from '@angular/core/testing';
import { ConfirmService } from './confirm.service';

describe('ConfirmService', () => {
  let confirm: ConfirmService;

  beforeEach(() => {
    confirm = TestBed.inject(ConfirmService);
  });

  it('resolves true when the main button is picked', async () => {
    const answer = confirm.ask('Remove the map?');
    expect(confirm.request()?.confirmLabel).toBe('Remove');
    confirm.answer('confirm');
    expect(await answer).toBe(true);
    expect(confirm.request()).toBeNull();
  });

  it('cancels an open question when a new one is asked', async () => {
    const first = confirm.choose({ message: 'One', confirmLabel: 'OK' });
    const second = confirm.choose({
      message: 'Two',
      confirmLabel: 'OK',
      secondaryLabel: "Don't save",
    });
    expect(await first).toBe('cancel');
    expect(confirm.request()?.secondaryLabel).toBe("Don't save");
    confirm.answer('secondary');
    expect(await second).toBe('secondary');
  });
});
