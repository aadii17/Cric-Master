// The web game built once more, able to describe itself: same sources, plus hooks the converter needs.
import { build } from 'esbuild'; import fs from 'fs'; import { parse, instrument } from './js2luau.mjs';
const swap = (s, a, b) => { if (!s.includes(a)) throw Error('not found: ' + a.slice(0, 60)); return s.replace(a, () => b); };
export const SKIP = /^_?(WebGL|WebXR|PMREM|CubeCamera|WebGPU|UniformsLib|ShaderChunk|ShaderLib|KTX|DDS|Audio|Animation|Bezier|Curve|.*(Loader|Helper|Controls)$)/;
const patches = {
  'main.js': s => {
    // players are made once, here, and only looked up later
    s = swap(s, "makePlayer(TEAMS[sim.bowl].look[i], i === 1 ? { ...f, gear: 'keep' } : f, TEAMS[sim.bowl].look[i], i > 1)", "FIGS[(i === 1 ? 'k' : i > 1 ? 'l' : 'f') + TEAMS[sim.bowl].look[i]]"); s = swap(s, 'new Avatar(5, KITS[2], 5)]', 'FIGS.umpire]'); s = swap(s, "new Avatar(n, { ...KITS[sim.bat], gear: 'bat' }, n)", "FIGS['b' + n]");
    s = swap(s, "scene.remove(a.root); a.root.traverse(o => { if (o.isMesh && !o.material.map) { o.geometry.dispose(); o.skeleton?.dispose(); } }); } const f = {", "scene.remove(a.root); } const f = {"); s = swap(s, 'let intro = true,', `const FIGS = {}; window.__figs = () => { for (let c = 0; c < CLUBS.length; c++) { dress([c, (c + 1) % CLUBS.length], 0); const K0 = KITS[0], f = { ...K0, hat: K0.field ?? K0.hat }; for (let k = 0; k < 11; k++) { const n = c * 3 + k, id = c * 100 + k; FIGS['b' + id] = new Avatar(n, { ...K0, gear: 'bat' }, n); FIGS['l' + id] = makePlayer(n, f, n, true); if (k < 5) FIGS['f' + id] = makePlayer(n, f, n, false); if (k < 2) FIGS['k' + id] = makePlayer(n, { ...f, gear: 'keep' }, n, false); } } FIGS.umpire = new Avatar(5, KITS[2], 5); dress(opt.clubs, opt.star); for (const k in FIGS) { FIGS[k].root.visible = false; } return FIGS; }; let intro = true,`);
    s = swap(s, 'opt.level = +a[2]', 'opt.level = +a.charAt(2)'); s = swap(s, 'const i = +a[4]', 'const i = +a.charAt(4)'); s = s.replaceAll('c[5] - 1', '(+c.charAt(5)) - 1'); // Luau text has no places in brackets
    s = s.replace(/window\.__hk = \{ speed: 1.*$/m, m => m + ' window.__app = { get scene() { return scene; }, R, get fx() { return fx; }, cam, get ball() { return ball; } };'); return s; },
  // the look list names a club and a place in it, so that every figure can be found again
  'clubs.js': s => swap(s, 'look = p.map((_, k) => c * 3 + k)', 'look = p.map((_, k) => c * 100 + k)'),
};
export async function page() {
  const r = await build({ absWorkingDir: process.cwd(), entryPoints: ['src/main.js'], bundle: true, write: false, format: 'esm', target: 'es2022', legalComments: 'none', loader: { '.bin': 'binary', '.webp': 'dataurl' }, define: { VERSION: JSON.stringify(JSON.parse(fs.readFileSync('package.json', 'utf8')).version) }, plugins: [{ name: 'p', setup(b) { b.onLoad({ filter: /[\\/]src[\\/]\w+\.js$/ }, a => { const n = a.path.split(/[\\/]/).at(-1); let s = fs.readFileSync(a.path, 'utf8'); if (patches[n]) s = patches[n](s); return { contents: s }; }); } }] });
  const src = r.outputFiles[0].text, P = parse(src), js = instrument(P, SKIP), names = [...P.top.keys()];
  const tail = `;window.__top={${names.map(n => `get ${n}(){return ${n}},`).join('')}};`; const html0 = fs.readFileSync('cric-master.html', 'utf8'), at = html0.lastIndexOf('<script>');
  const pre = `window.__fn=new Map();window.__f=(id,f,c,t)=>{__fn.set(f,[id,c,t]);return f};{const o=EventTarget.prototype.addEventListener;window.__ls=[];EventTarget.prototype.addEventListener=function(t,f,x){__ls.push([this,t,f]);return o.call(this,t,f,x)}}`;
  const html = html0.slice(0, at) + `<script>${pre}</script><script type="module">` + (js.replace(/requestAnimationFrame\(loop\);\s*if \(hold\)/, m => m) + tail).replace(/<\/script/gi, '<\\/script') + '</script></body></html>';
  return { P, html };
}
