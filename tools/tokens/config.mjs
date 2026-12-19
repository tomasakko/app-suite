// App suite token build (Style Dictionary v5). Run from the repo root: npm run tokens
//   packages/tokens-web/css|scss/tokens.*          base scales (any web app: Angular, React, Vue, ...)
//   packages/tokens-web/css|scss/<theme>.*         semantic tokens per theme
//   packages/tokens-web/js/                        the same as ES modules + .d.ts (CSS-ready strings)
//   packages/flutter/suite_tokens/lib/src/*.dart   typed Flutter constants (Tokens, CyberTokens, ...)
import StyleDictionary from 'style-dictionary';

import { readFileSync } from 'node:fs';

export const themes = ['grey', 'bordeaux', 'dark-blue', 'cyber'];
const root = new URL('../../', import.meta.url).pathname;
const web = 'packages/tokens-web/';
const dart = 'packages/flutter/suite_tokens/lib/src/';
/** id, name and swatch (bg, surface, highlight) of each theme, for theme pickers. */
export const themeInfo = themes.map((id) => {
  const json = JSON.parse(readFileSync(`${root}tokens/themes/${id}.tokens.json`, 'utf8'));
  return { id, name: json.$extensions['app-suite.theme'].name };
});
const isTheme = (t) => t.filePath.includes('/themes/');
const isBase = (t) => !isTheme(t);
const pascal = (s) => s.replace(/(^|-)(\w)/g, (_, __, c) => c.toUpperCase());
const val = (t) => t.$value ?? t.value;
const n = (x) => (Number.isInteger(x) ? `${x}.0` : `${x}`);
const dim = (d) => (typeof d === 'object' ? d.value : parseFloat(d));

// ---------- colour helpers ----------
function hex8(c) {
  let h = c.replace('#', '');
  if (h.length === 3) h = [...h].map((x) => x + x).join('');
  if (h.length === 6) h += 'ff';
  return h.toLowerCase();
}
const dartColor = (c) => { const h = hex8(c); return `Color(0x${(h.slice(6) + h.slice(0, 6)).toUpperCase()})`; };
const rgba = (c, a = 1) => { const h = hex8(c); const [r, g, b] = [0, 2, 4].map((i) => parseInt(h.slice(i, i + 2), 16));
  return `rgba(${r},${g},${b},${+(a * parseInt(h.slice(6), 16) / 255).toFixed(3)})`; };

// ---------- CSS / SCSS ----------
StyleDictionary.registerTransform({ name: 'suite/css/gradient', type: 'value', filter: (t) => t.$type === 'gradient',
  transform: (t) => `linear-gradient(${t.$extensions?.['app-suite.angle'] ?? 180}deg, ${val(t).map((s) => `${s.color} ${Math.round(s.position * 100)}%`).join(', ')})` });
StyleDictionary.registerTransform({ name: 'suite/css/rays', type: 'value', filter: (t) => String(t.$type).startsWith('rays-'),
  transform: (t) => {
    const v = val(t); const at = `${v.origin.x}px ${v.origin.y}px`;
    if (t.$type === 'rays-glow') return `radial-gradient(circle at ${at}, ${rgba(v.color)}, ${rgba(v.mid)} ${v.midRadius}px, transparent ${v.radius}px)`;
    if (t.$type === 'rays-fade') return `radial-gradient(circle at ${at}, #000 ${v.stops[0]}px, rgba(0,0,0,0.5) ${v.stops[1]}px, transparent ${v.stops[2]}px)`;
    const stops = v.beams.flatMap((b) => [`transparent ${+(b.angle - b.spread).toFixed(2)}deg`, `${rgba(v.color, b.opacity)} ${b.angle}deg`, `transparent ${+(b.angle + b.spread).toFixed(2)}deg`]);
    return `conic-gradient(from 0deg at ${at}, transparent 0deg, ${stops.join(', ')}, transparent 360deg)`;
  } });
// CSS text-shadow takes no spread value.
StyleDictionary.registerTransform({ name: 'suite/css/text-shadow', type: 'value', filter: (t) => t.path[0] === 'text-shadow',
  transform: (t) => { const v = val(t); return `${dim(v.offsetX)}px ${dim(v.offsetY)}px ${dim(v.blur)}px ${v.color}`; } });
StyleDictionary.registerTransform({ name: 'suite/css/em', type: 'value', filter: (t) => t.path.includes('letter-spacing'), transform: (t) => `${val(t)}em` });
// Ours go first so the built-in shadow shorthand doesn't claim text-shadow tokens.
const ours = ['suite/css/text-shadow', 'suite/css/gradient', 'suite/css/rays', 'suite/css/em'];
const cssT = [...ours, ...StyleDictionary.hooks.transformGroups.css];
const scssT = [...ours, ...StyleDictionary.hooks.transformGroups.scss];

// ---------- Dart ----------
function dartAlign(deg) { const r = (deg * Math.PI) / 180; const x = +Math.sin(r).toFixed(3); const y = +(-Math.cos(r)).toFixed(3); return [`Alignment(${n(-x)}, ${n(-y)})`, `Alignment(${n(x)}, ${n(y)})`]; }
function dartValue(t) {
  const v = val(t);
  // Transitive: a reference to an already-transformed token arrives as Dart code.
  if (typeof v === 'string' && (/^[A-Z]\w*\(/.test(v) || /^'.*'$/.test(v))) return v;
  switch (t.$type) {
    case 'color': return dartColor(v);
    case 'dimension': return n(dim(v));
    case 'number': return n(v);
    case 'fontWeight': return `FontWeight.w${v}`;
    case 'fontFamily': return `'${Array.isArray(v) ? v[0] : v}'`;
    case 'duration': return `Duration(milliseconds: ${dim(v)})`;
    case 'cubicBezier': return `Cubic(${v.map(n).join(', ')})`;
    case 'border': return `BorderSide(color: ${dartColor(v.color)}, width: ${n(dim(v.width))})`;
    case 'shadow': {
      const args = `color: ${dartColor(v.color)}, offset: Offset(${n(dim(v.offsetX))}, ${n(dim(v.offsetY))}), blurRadius: ${n(dim(v.blur))}`;
      return t.path[0] === 'text-shadow' ? `Shadow(${args})` : `BoxShadow(${args}, spreadRadius: ${n(dim(v.spread ?? 0))})`;
    }
    case 'gradient': {
      const [b, e] = dartAlign(t.$extensions?.['app-suite.angle'] ?? 180);
      return `LinearGradient(begin: ${b}, end: ${e}, colors: [${v.map((s) => dartColor(s.color)).join(', ')}], stops: [${v.map((s) => n(s.position)).join(', ')}])`;
    }
    case 'rays-beams': return `(origin: Offset(${n(v.origin.x)}, ${n(v.origin.y)}), color: ${dartColor(v.color)}, beams: [${v.beams.map((b) => `(angle: ${n(b.angle)}, opacity: ${n(b.opacity)}, spread: ${n(b.spread)})`).join(', ')}])`;
    case 'rays-glow': return `(origin: Offset(${n(v.origin.x)}, ${n(v.origin.y)}), color: ${dartColor(v.color)}, mid: ${dartColor(v.mid)}, midRadius: ${n(v.midRadius)}, radius: ${n(v.radius)})`;
    case 'rays-fade': return `(origin: Offset(${n(v.origin.x)}, ${n(v.origin.y)}), stops: [${v.stops.map(n).join(', ')}])`;
    default: throw new Error(`No Dart transform for $type ${t.$type} (${t.path.join('.')})`);
  }
}
StyleDictionary.registerTransform({ name: 'suite/dart/value', type: 'value', transitive: true, transform: dartValue });
StyleDictionary.registerFormat({ name: 'suite/dart/class', format: ({ dictionary, options }) => {
  const lines = dictionary.allTokens
    // Flutter has no inset BoxShadow; those DTD panel shadows stay web-only.
    .filter((t) => !(t.$type === 'shadow' && (t.original.$value ?? t.original.value)?.inset))
    .map((t) => `${t.$description ? `  /// ${t.$description}\n` : ''}  static const ${t.name} = ${val(t)};`);
  return `// GENERATED by app-suite tools/tokens from tokens/*.json. Do not edit.\n// ignore_for_file: constant_identifier_names\n\nimport 'package:flutter/widgets.dart';\n\nabstract final class ${options.className} {\n${lines.join('\n')}\n}\n`;
} });
const dartT = ['attribute/cti', 'name/camel', 'suite/dart/value'];
const jsT = [...ours, ...StyleDictionary.hooks.transformGroups.js.filter((t) => t !== 'color/hex' && t !== 'name/pascal'), 'color/css', 'name/camel'];

const header = { fileHeader: 'suite/header' };
StyleDictionary.registerFileHeader({ name: 'suite/header', fileHeader: () => ['GENERATED by app-suite tools/tokens from tokens/*.json. Do not edit.'] });

export default [
  { source: [`${root}tokens/base.tokens.json`],
    platforms: {
      css: { transforms: cssT, buildPath: `${web}css/`, files: [{ destination: 'tokens.css', format: 'css/variables', filter: isBase, options: header }] },
      scss: { transforms: scssT, buildPath: `${web}scss/`, files: [{ destination: '_tokens.scss', format: 'scss/variables', filter: isBase, options: header }] },
      js: { transforms: jsT, buildPath: `${web}js/`, files: [
        { destination: 'tokens.js', format: 'javascript/es6', filter: isBase, options: header },
        { destination: 'tokens.d.ts', format: 'typescript/es6-declarations', filter: isBase, options: header }] },
      flutter: { transforms: dartT, buildPath: dart, files: [{ destination: 'tokens.dart', format: 'suite/dart/class', filter: isBase, options: { className: 'Tokens' } }] },
    } },
  ...themes.map((theme) => ({
    source: [`${root}tokens/base.tokens.json`, `${root}tokens/themes/${theme}.tokens.json`],
    platforms: {
      // Grey is the default on :root; every theme also answers to html[data-theme='<id>'].
      css: { transforms: cssT, buildPath: `${web}css/`, files: [{ destination: `${theme}.css`, format: 'css/variables', filter: isTheme,
        options: { ...header, selector: theme === 'grey' ? `:root, html[data-theme='grey']` : `html[data-theme='${theme}']`, outputReferences: false } }] },
      scss: { transforms: scssT, buildPath: `${web}scss/`, files: [{ destination: `_${theme}.scss`, format: 'scss/variables', filter: isTheme, options: header }] },
      js: { transforms: jsT, buildPath: `${web}js/themes/`, files: [
        { destination: `${theme}.js`, format: 'javascript/es6', filter: isTheme, options: header },
        { destination: `${theme}.d.ts`, format: 'typescript/es6-declarations', filter: isTheme, options: header }] },
      flutter: { transforms: dartT, buildPath: dart, files: [{ destination: `${theme.replace('-', '_')}_tokens.dart`, format: 'suite/dart/class', filter: isTheme,
        options: { className: `${pascal(theme)}Tokens` } }] },
    },
  })),
];
