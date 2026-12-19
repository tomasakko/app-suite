import { TestBed } from '@angular/core/testing';
import { DropdownPicker } from './dropdown-picker';

describe('DropdownPicker', () => {
  async function setup(locked = false) {
    const fixture = TestBed.createComponent(DropdownPicker);
    fixture.componentRef.setInput('items', [
      { id: 'a', label: 'Cave' },
      { id: 'b', label: 'Castle', badgeLabel: 'shared' },
    ]);
    fixture.componentRef.setInput('currentId', 'a');
    fixture.componentRef.setInput('label', 'Maps');
    fixture.componentRef.setInput('locked', locked);
    await fixture.whenStable();
    return { fixture, element: fixture.nativeElement as HTMLElement };
  }

  it('marks the current item and emits picks and removals', async () => {
    const { fixture, element } = await setup();
    const picked: string[] = [];
    const removed: string[] = [];
    fixture.componentInstance.selected.subscribe((id) => picked.push(id));
    fixture.componentInstance.removed.subscribe((item) => removed.push(item.name));

    const options = element.querySelectorAll('.picker-option');
    expect(options[0].classList).toContain('current');
    expect(options[1].textContent).toContain('(shared)');
    options[1].querySelector<HTMLButtonElement>('button')!.click();
    options[1].querySelector<HTMLButtonElement>('.picker-remove')!.click();
    expect(picked).toEqual(['b']);
    expect(removed).toEqual(['Castle']);
  });

  it('only allows the current item when locked', async () => {
    const { element } = await setup(true);
    const [current, other] = element.querySelectorAll<HTMLElement>('.picker-option');
    expect(current.querySelector('button')!.disabled).toBe(false);
    expect(other.querySelector('button')!.disabled).toBe(true);
    expect(current.querySelector<HTMLButtonElement>('.picker-remove')!.disabled).toBe(true);
  });
});
