import { TestBed } from '@angular/core/testing';
import { FileButton } from './file-button';

describe('FileButton', () => {
  it('emits the chosen file and resets the input', async () => {
    const fixture = TestBed.createComponent(FileButton);
    fixture.componentRef.setInput('label', 'Upload map');
    await fixture.whenStable();
    const files: File[] = [];
    fixture.componentInstance.fileSelected.subscribe((file) => files.push(file));

    const element: HTMLElement = fixture.nativeElement;
    const input = element.querySelector<HTMLInputElement>('input[type="file"]')!;
    expect(element.querySelector(`label[for="${input.id}"]`)?.textContent).toContain('Upload map');

    const file = new File(['x'], 'map.png', { type: 'image/png' });
    Object.defineProperty(input, 'files', { value: [file], configurable: true });
    input.dispatchEvent(new Event('change'));
    expect(files).toEqual([file]);
    expect(input.value).toBe('');
  });

  it('shows only the icon, with the label as tooltip, when icon is set', async () => {
    const fixture = TestBed.createComponent(FileButton);
    fixture.componentRef.setInput('label', 'Upload map');
    fixture.componentRef.setInput('icon', 'upload');
    await fixture.whenStable();
    const label = (fixture.nativeElement as HTMLElement).querySelector('label')!;
    expect(label.classList).toContain('icon-button');
    expect(label.getAttribute('title')).toBe('Upload map');
  });
});
