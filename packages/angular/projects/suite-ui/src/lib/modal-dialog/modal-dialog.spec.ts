import { TestBed } from '@angular/core/testing';
import { ModalDialog } from './modal-dialog';

describe('ModalDialog', () => {
  async function setup(inputs: Record<string, unknown> = {}) {
    const fixture = TestBed.createComponent(ModalDialog);
    fixture.componentRef.setInput('heading', 'Rename map');
    for (const [key, value] of Object.entries(inputs)) fixture.componentRef.setInput(key, value);
    await fixture.whenStable();
    return { fixture, element: fixture.nativeElement as HTMLElement };
  }

  it('labels the dialog with its heading', async () => {
    const { element } = await setup();
    const dialog = element.querySelector('[role="dialog"]')!;
    expect(dialog.getAttribute('aria-modal')).toBe('true');
    const heading = element.querySelector('h2')!;
    expect(dialog.getAttribute('aria-labelledby')).toBe(heading.id);
    expect(heading.textContent).toBe('Rename map');
  });

  it('emits submitted, cancelled and secondary', async () => {
    const { fixture, element } = await setup({ secondaryLabel: "Don't save", submitLabel: 'Save' });
    const events: string[] = [];
    fixture.componentInstance.submitted.subscribe(() => events.push('submit'));
    fixture.componentInstance.cancelled.subscribe(() => events.push('cancel'));
    fixture.componentInstance.secondary.subscribe(() => events.push('secondary'));

    const [cancel, secondary, save] = element.querySelectorAll('button');
    expect(save.textContent).toBe('Save');
    cancel.click();
    secondary.click();
    element.querySelector('form')!.dispatchEvent(new Event('submit'));
    element
      .querySelector('.backdrop')!
      .dispatchEvent(new KeyboardEvent('keydown', { key: 'Escape' }));
    expect(events).toEqual(['cancel', 'secondary', 'submit', 'cancel']);
  });

  it('leaves out Cancel when cancelLabel is null', async () => {
    const { element } = await setup({ cancelLabel: null });
    expect(element.querySelectorAll('button').length).toBe(1);
  });
});
