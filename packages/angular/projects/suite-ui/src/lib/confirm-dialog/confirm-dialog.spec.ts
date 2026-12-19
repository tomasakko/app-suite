import { TestBed } from '@angular/core/testing';
import { ConfirmDialog } from './confirm-dialog';
import { ConfirmService } from './confirm.service';

describe('ConfirmDialog', () => {
  it('shows the question and answers with the clicked button', async () => {
    const fixture = TestBed.createComponent(ConfirmDialog);
    const confirm = TestBed.inject(ConfirmService);
    const element: HTMLElement = fixture.nativeElement;
    await fixture.whenStable();
    expect(element.querySelector('[role="dialog"]')).toBeNull();

    const answer = confirm.ask('Remove the goblin?');
    await fixture.whenStable();
    expect(element.querySelector('h2')?.textContent).toContain('Are you sure?');
    expect(element.querySelector('p')?.textContent).toContain('Remove the goblin?');

    const buttons = [...element.querySelectorAll('button')].map((b) => b.textContent?.trim());
    expect(buttons).toEqual(['Cancel', 'Remove']);
    element.querySelector<HTMLButtonElement>('button')!.click();
    expect(await answer).toBe(false);
  });
});
