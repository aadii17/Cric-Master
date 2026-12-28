// Bundles everything into one HTML file that opens with a double-click.
import { build } from 'esbuild'; import fs from 'fs';
const r = await build({ entryPoints: ['src/main.js'], bundle: true, minify: true, write: false, format: 'iife', target: 'es2022', legalComments: 'none' });
const b64 = f => fs.readFileSync(f).toString('base64');
const font = (n, f, w) => `@font-face{font-family:"${n}";font-weight:${w};src:url(data:font/woff2;base64,${b64(f)}) format("woff2")}`;
const css = font('Lilita One', 'node_modules/@fontsource/lilita-one/files/lilita-one-latin-400-normal.woff2', 400) + font('Figtree', 'node_modules/@fontsource-variable/figtree/files/figtree-latin-wght-normal.woff2', '300 900') + font('Barlow Condensed', 'node_modules/@fontsource/barlow-condensed/files/barlow-condensed-latin-700-italic.woff2', '700;font-style:italic') + font('Caveat Brush', 'node_modules/@fontsource/caveat-brush/files/caveat-brush-latin-400-normal.woff2', 400) + fs.readFileSync('src/style.css', 'utf8') + fs.readFileSync('src/comic.css', 'utf8');
const js = r.outputFiles[0].text.replace(/<\/script/gi, '<\\/script');
fs.writeFileSync('cric-master.html', fs.readFileSync('src/index.html', 'utf8').replace('/*CSS*/', () => css).replace('/*JS*/', () => js));
console.log('cric-master.html', (fs.statSync('cric-master.html').size / 1e6).toFixed(2), 'MB');
