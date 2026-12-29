// The harbour town around the ground: hillside houses, a raised street with its cars, lamps and wires, a scoreboard and birds.
// Everything is collected into a handful of merged meshes, so a whole town costs only a few draws.
import * as THREE from 'three'; import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';
import { sunny } from './light.js'; import { toon } from './avatar.js'; import { canopy, leafMat, rnd, wind } from './foliage.js';
const { cos, sin, PI } = Math, C = new THREE.Color(), M = new THREE.Matrix4(), Q = new THREE.Quaternion(), E = new THREE.Euler(), P = new THREE.Vector3(), S = new THREE.Vector3();
export const TERRACE = 2.4, BANK0 = 57, BANK1 = 69.5, OPEN = 2.76; // the sea side stays open
export const bankY = d => (d >= BANK1 ? TERRACE : Math.max(0, (d - BANK0) / (BANK1 - BANK0)) * TERRACE);

export class Kit {
  constructor() { this.b = new Map(); this.base = new THREE.Matrix4(); }
  at(x, y, z, ry = 0, s = 1) { this.base.compose(P.set(x, y, z), Q.setFromEuler(E.set(0, ry, 0)), S.setScalar(s)); return this; }
  ring(a, d, y, s) { return this.at(cos(a) * d, y, sin(a) * d, -a - PI / 2, s); } // local +z looks at the pitch
  put(mat, geo, x = 0, y = 0, z = 0, col = 0xffffff, rx = 0, ry = 0, rz = 0) {
    const g = geo.index ? geo.toNonIndexed() : geo.clone(); g.applyMatrix4(M.compose(P.set(x, y, z), Q.setFromEuler(E.set(rx, ry, rz)), S.setScalar(1)).premultiply(this.base)); for (const k of Object.keys(g.attributes)) if (!/^(position|normal|uv)$/.test(k)) g.deleteAttribute(k);
    const n = g.attributes.position.count, c = new Float32Array(n * 3); C.set(col); for (let i = 0; i < n; i++) c.set([C.r, C.g, C.b], i * 3); g.setAttribute('color', new THREE.BufferAttribute(c, 3)); if (!this.b.has(mat)) this.b.set(mat, []); this.b.get(mat).push(g); return this;
  }
  build(scene) { for (const [mat, l] of this.b) { const m = new THREE.Mesh(mergeGeometries(l), mat); m.matrixAutoUpdate = false; scene.add(m); } }
}
export const box = (w, h, d) => new THREE.BoxGeometry(w, h, d), cyl = (a, b, h, n = 8) => new THREE.CylinderGeometry(a, b, h, n);
// Hip roof: four sloping sides and a short ridge.
function hip(w, d, h) {
  const r = Math.max(0.6, (w - d) / 2 + 0.6), A = [-w / 2, 0, d / 2], B = [w / 2, 0, d / 2], F = [w / 2, 0, -d / 2], D = [-w / 2, 0, -d / 2], R1 = [-r, h, 0], R2 = [r, h, 0], pos = [], uv = [], sl = Math.hypot(d / 2, h), se = Math.hypot(w / 2 - r, h);
  const tri = (l, u) => { for (const v of l) pos.push(...v); uv.push(...u); }; for (const [p, q, t, s] of [[A, B, R2, R1], [F, D, R1, R2]]) { tri([p, q, t], [0, 0, w, 0, w / 2 + r, sl]); tri([p, t, s], [0, 0, w / 2 + r, sl, w / 2 - r, sl]); } tri([B, F, R2], [0, 0, d, 0, d / 2, se]); tri([D, A, R1], [0, 0, d, 0, d / 2, se]);
  const g = new THREE.BufferGeometry(); g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3)); g.setAttribute('uv', new THREE.Float32BufferAttribute(uv.map(v => v * 0.45), 2)); g.computeVertexNormals(); return g;
}
const arcWall = (r0, r1, h, seg = 90) => new THREE.CylinderGeometry(r1, r0, h, seg, 1, true, PI / 2 - OPEN, OPEN * 2), arcTop = (r0, r1, seg = 90) => new THREE.RingGeometry(r0, r1, seg, 1, -OPEN, OPEN * 2).rotateX(-PI / 2).scale(1, 1, -1);

export function carShape(k, solid, col, bare = false) { const sh = new THREE.Shape(); sh.moveTo(-2, 0.35); sh.lineTo(-2.02, 0.95); sh.quadraticCurveTo(-1.95, 1.12, -1.4, 1.14); sh.quadraticCurveTo(-1.1, 1.8, -0.7, 1.82); sh.lineTo(0.7, 1.82); sh.quadraticCurveTo(1.05, 1.8, 1.25, 1.2); sh.quadraticCurveTo(1.95, 1.12, 2.02, 0.9); sh.lineTo(2, 0.35); const g = new THREE.ExtrudeGeometry(sh, { depth: 1.3, bevelSize: 0.12, bevelThickness: 0.12, bevelSegments: 2, curveSegments: 5 }); k.put(solid, g, 0, 0, -0.65, col); k.put(solid, box(1.0, 0.46, 1.6), -0.55, 1.47, 0, 0x33505e); k.put(solid, box(0.8, 0.46, 1.6), 0.5, 1.47, 0, 0x33505e); for (const x of [-1.2, 1.25]) { k.put(solid, cyl(0.38, 0.38, 1.7, 22), x, 0.38, 0, 0x2a2430, PI / 2); k.put(solid, cyl(0.22, 0.22, 1.74, 16), x, 0.38, 0, 0xe9e2d0, PI / 2); } for (const x of [-2.05, 2.05]) k.put(solid, box(0.16, 0.16, 1.66), x, 0.46, 0, 0xd8d4c8); for (const x of [-1.02, 0.02, 1.0]) k.put(solid, box(0.025, 0.72, 1.565), x, 0.86, 0, 0x5a3a34); for (const x of [-0.85, 0.2]) k.put(solid, box(0.2, 0.04, 1.62), x, 1.06, 0, 0xd8d4c8); if (!bare) { for (const z of [-0.6, 0.6]) k.put(solid, box(1.5, 0.05, 0.05), 0, 2.02, z, 0x26343c); k.put(solid, box(0.9, 0.24, 1.0), 0.1, 2.12, 0, 0x9a6238); } for (const z of [-0.5, 0.5]) { k.put(solid, box(0.06, 0.2, 0.3), 2.1, 0.8, z, 0xfff2c4); k.put(solid, box(0.06, 0.2, 0.26), -2.12, 0.85, z, 0xc8402e); } }
export function buildTown(world, canvas) {
  const scene = world.scene, k = new Kit(), solid = sunny(toon(0xffffff, { vertexColors: true }), 0.24), lamp = world.lampMat, vtx = m => { m.vertexColors = true; return m; };
  // ---- ground around the field: a grass bank up to a stone-walled street, then two more terraces for the houses behind
  const grassT = canvas(512, 512, (g, w) => { g.fillStyle = '#7d9b40'; g.fillRect(0, 0, w, w); for (let i = 0; i < 5200; i++) { g.strokeStyle = ['rgba(186,204,92,.4)', 'rgba(54,104,52,.38)', 'rgba(222,216,120,.24)'][i % 3]; g.lineWidth = 2 + rnd() * 3; const x = rnd() * w, y = rnd() * w; g.beginPath(); g.moveTo(x, y); g.lineTo(x + (rnd() - 0.5) * 8, y - 8 - rnd() * 18); g.stroke(); } }, [70, 3]);
  const stoneT = canvas(512, 256, (g, w, h) => { g.fillStyle = '#a98d72'; g.fillRect(0, 0, w, h); for (let r = 0; r < 6; r++) for (let x = -20 + (r % 2) * 26; x < w;) { const q = 36 + rnd() * 40; g.fillStyle = ['#d9c09a', '#cfb18a', '#e4cfaa', '#c2a585', '#d2b796'][rnd() * 5 | 0]; g.beginPath(); g.roundRect(x, r * 43 + 2, q - 4, 38, 8); g.fill(); g.fillStyle = 'rgba(255,248,220,.3)'; g.fillRect(x + 6, r * 43 + 5, q - 18, 5); x += q; } }, [60, 1]);
  const paveT = canvas(256, 256, (g, w) => { g.fillStyle = '#d8c3a0'; g.fillRect(0, 0, w, w); for (let i = 0; i < 260; i++) { g.fillStyle = ['rgba(150,112,92,.16)', 'rgba(255,244,214,.26)', 'rgba(120,100,120,.1)'][i % 3]; g.fillRect(rnd() * w, rnd() * w, 10 + rnd() * 40, 6 + rnd() * 14); } }, [1, 1]);
  const flat = (g, map, y, side = THREE.DoubleSide) => { const m = new THREE.Mesh(g, new THREE.MeshLambertMaterial({ map, side })); m.position.y = y; scene.add(m); return m; };
  flat(arcWall(BANK0, BANK1, TERRACE), grassT, TERRACE / 2, THREE.BackSide); flat(arcTop(BANK1, 98), paveT, TERRACE); world.lit(flat(arcWall(BANK1 + 0.02, BANK1, 0.75), stoneT, TERRACE + 0.37).material, 0.4);
  const stone2 = stoneT.clone(); stone2.repeat.set(60, 2); for (const [r, y0, y1] of [[97, TERRACE, 6.6], [114, 6.6, 11.5]]) { world.lit(flat(arcWall(r, r, y1 - y0), stone2, (y0 + y1) / 2).material, 0.35); const g = flat(arcTop(r, r + 19), grassT, y1); g.receiveShadow = false; }

  // ---- houses: a few painted fronts, reused at different sizes along three rising streets
  const tile = new THREE.MeshLambertMaterial({ map: canvas(256, 256, g => { g.fillStyle = '#5e4640'; g.fillRect(0, 0, 256, 256); for (let y = 0; y < 8; y++) for (let x = 0; x < 12; x++) { g.fillStyle = ['#94695a', '#87604f', '#a0755f', '#7a5648', '#966c58', '#8a6252'][rnd() * 6 | 0]; g.beginPath(); g.roundRect(x * 21.3 + 1, y * 32 + 1, 19, 34, [0, 0, 9, 9]); g.fill(); g.fillStyle = 'rgba(255,220,160,.3)'; g.fillRect(x * 21.3 + 5, y * 32 + 3, 4, 22); } }, [1, 1]) }); world.lit(tile, 0.2);
  const stripe = c => { const m = new THREE.MeshLambertMaterial({ side: THREE.DoubleSide, map: canvas(256, 32, g => { for (let i = 0; i < 12; i++) { g.fillStyle = i % 2 ? '#fff4dc' : c; g.fillRect(i * 21.34, 0, 22, 32); } }) }); return world.lit(m, 0.35); }, red = stripe('#d8432a'), teal = stripe('#2b8a8c');
  const V = [[10, 9.5, 0xa39c92, 1], [12, 11.5, 0xa2977f, 0], [9, 12.5, 0x968a80, 1], [11, 8.8, 0xaaa496, 1], [13, 10.5, 0xa69c84, 0], [8.5, 9.8, 0x9a9088, 0], [11, 13, 0xa69c8a, 1], [10, 10.8, 0x92877c, 0], [12, 8.6, 0xa2987f, 1]].map(([w, h, col, shop]) => ({ w, h, col, shop, m: vtx(world.facade(w, h, '#' + new THREE.Color(col).getHexString(), !!shop)) }));
  const house = (k, v, n) => {
    const { w, h, m, col, shop } = V[v], D = 7.5; k.put(m, new THREE.PlaneGeometry(w, h), 0, h / 2, D / 2 + 0.01); k.put(solid, box(w, h, D), 0, h / 2, 0, C.set(col).multiplyScalar(0.86).getHex());
    k.put(solid, box(w + 1.3, 0.22, D + 1.3), 0, h + 0.08, 0, 0xf3e4c4); k.put(solid, box(w + 0.7, 0.2, D + 0.7), 0, h - 0.12, 0, 0x8a5a3c); k.put(tile, hip(w + 1.6, D + 1.6, 2.3 + (n % 3) * 0.35), 0, h + 0.18, 0);
    const cx = (n % 2 ? 1 : -1) * w * 0.24; k.put(solid, box(0.8, 2.1, 0.8), cx, h + 1.9, 0.6, 0xe6cfa6); k.put(solid, box(1.05, 0.2, 1.05), cx, h + 2.95, 0.6, 0xa8573f); for (const q of [-0.2, 0.2]) k.put(solid, cyl(0.12, 0.15, 0.45, 6), cx + q, h + 3.2, 0.6, 0xc9572f);
    if (n % 4 === 1) { k.put(solid, box(1.7, 1.5, 1.6), -cx, h + 0.95, D / 2 - 0.5, col); k.put(tile, hip(2.3, 2.2, 0.8), -cx, h + 1.7, D / 2 - 0.5); k.put(solid, box(0.8, 0.9, 0.05), -cx, h + 1.0, D / 2 + 0.33, 0x35566a); }
    if (shop) { k.put(n % 3 ? red : teal, box(w * 0.92, 0.07, 2), 0, 3, D / 2 + 0.95, 0xffffff, 0.42); k.put(n % 3 ? red : teal, new THREE.PlaneGeometry(w * 0.92, 0.42), 0, 2.38, D / 2 + 1.86); }
    else if (n % 2) { k.put(solid, box(w * 0.5, 0.14, 1.1), 0, h * 0.5, D / 2 + 0.55, 0xf3e4c4); for (let i = 0; i <= 8; i++) k.put(solid, box(0.05, 0.8, 0.05), (i / 8 - 0.5) * w * 0.5, h * 0.5 + 0.45, D / 2 + 1.05, 0x2c3a44); k.put(solid, box(w * 0.5, 0.07, 0.07), 0, h * 0.5 + 0.87, D / 2 + 1.05, 0x2c3a44); }
  };
  world.parts = { solid, tile, red, teal, hip, house };
  let n = 0; for (const [d, y, gap] of [[88, TERRACE, 0.9], [105, 6.6, 1.2], [123, 11.5, 2.6]]) for (let a = -OPEN + 0.09; a < OPEN - 0.06;) { const v = (n * 5 + (d > 100 ? 2 : 0)) % V.length, half = V[v].w / 2 / d; a += half; k.ring(a, d + (n % 3) * 0.7, y - 0.05, 0.94 + rnd() * 0.16); house(k, v, n); a += half + gap / d + (n % 5 === 4 ? 4.4 / d : 0); n++; }

  // ---- street life
  const pole = 0x6b4a34, iron = 0x2c3a44, L = [], tops = [];
  for (let a = -2.66; a < 2.7; a += 0.19) { // lamps
    k.ring(a, 71.4, TERRACE); k.put(solid, cyl(0.07, 0.11, 4.4, 6), 0, 2.2, 0, iron); k.put(solid, box(0.9, 0.07, 0.07), 0, 4.2, 0, iron); for (const s of [-1, 1]) { k.put(lamp, new THREE.SphereGeometry(0.23, 8, 6), s * 0.45, 4.45, 0); k.put(solid, new THREE.ConeGeometry(0.28, 0.2, 7), s * 0.45, 4.74, 0, iron); }
  }
  for (let a = -2.58; a < 2.7; a += 0.235) { k.ring(a, 75, TERRACE); k.put(solid, cyl(0.13, 0.2, 10.4, 7), 0, 5.2, 0, pole); for (const [y, w] of [[9.8, 2.6], [8.9, 2]]) { k.put(solid, box(w, 0.16, 0.16), 0, y, 0, pole); for (const s of [-1, 1]) k.put(solid, cyl(0.08, 0.08, 0.25, 6), s * (w / 2 - 0.15), y + 0.2, 0, 0xf3e4c4); } tops.push([[-1.15, 10], [1.15, 10], [-0.85, 9.1], [0.85, 9.1]].map(([x, y]) => new THREE.Vector3(x, y, 0).applyMatrix4(k.base))); if (tops.length % 3 === 1) k.put(solid, cyl(0.34, 0.34, 1, 9), 0.4, 7.6, 0.2, 0x8c97a0); }
  for (let i = 1; i < tops.length; i++) for (let j = 0; j < 4; j++) for (let q = 0; q < 10; q++) for (const e of [0, 1]) { const t = (q + e) / 10; P.lerpVectors(tops[i - 1][j], tops[i][j], t); L.push(P.x, P.y - sin(t * PI) * 0.9, P.z); }
  const wires = new THREE.LineSegments(new THREE.BufferGeometry().setAttribute('position', new THREE.Float32BufferAttribute(L, 3)), new THREE.LineBasicMaterial({ color: 0x3a3048, transparent: true, opacity: 0.75 })); wires.frustumCulled = false; scene.add(wires);
  const car = (a, col) => { k.ring(a, 78.5, TERRACE, 1.15); carShape(k, solid, col); };
  [[-0.62, 0xf0b53c], [-1.05, 0x2b8a8c], [-1.9, 0xd8503a], [0.55, 0xf3e4c4], [1.2, 0xe28a3c], [2.35, 0x5fa3a0], [2.62, 0xd8503a], [-2.45, 0xf0b53c]].forEach(([a, c]) => car(a, c));
  for (let a = -2.6; a < 2.7; a += 0.31) { k.ring(a + 0.05, 72.6, TERRACE); for (const y of [0.5, 0.95]) k.put(solid, box(2.1, 0.12, y < 0.6 ? 0.55 : 0.1), 0, y, y < 0.6 ? 0 : -0.26, 0xb5713c); for (const s of [-0.85, 0.85]) k.put(solid, box(0.1, 0.95, 0.5), s, 0.45, -0.05, iron); }
  for (const a of [-0.5, -0.92, -1.34, 1.02, 2.2, 2.5, -2.3]) for (const s of [-1, 1]) { k.ring(a + s * 0.026, 81, TERRACE); k.put(solid, cyl(0.05, 0.05, 2.9, 6), 0, 1.45, 0, 0xf3e4c4); k.put(s > 0 ? red : teal, new THREE.ConeGeometry(1.6, 0.8, 10, 1, true), 0, 2.9, 0); k.put(solid, cyl(0.6, 0.6, 0.08, 10), 0, 0.95, 0, 0xfff4dc); for (const q of [-1, 1]) k.put(solid, box(0.45, 0.5, 0.45), q * 0.95, 0.35, 0, 0x2c6a5c); }
  for (const a of [-0.72, -0.8, 0.8, 2.42]) { k.ring(a, 70.6, TERRACE); for (const x of [-0.52, 0.52]) k.put(solid, new THREE.TorusGeometry(0.34, 0.035, 5, 14), x, 0.36, 0, 0x2a2430); for (const [x, y, w, r] of [[0, 0.62, 0.8, 0.5], [0.12, 0.82, 0.75, 0], [0.42, 0.72, 0.62, -1.25], [-0.25, 0.7, 0.6, 1.2]]) k.put(solid, box(w, 0.05, 0.05), x, y, 0, a < 0 ? 0xd8503a : 0x2b8a8c, 0, 0, r); k.put(solid, box(0.05, 0.05, 0.5), 0.55, 1.08, 0, iron); }

  // picnic rugs and parasols on the bank
  for (let i = 0; i < 26; i++) { const a = [-1.5, -1.3, 1.3, 1.55, 1.45, -1.4, 1.62, -1.6][i % 8] + (rnd() - 0.5) * 0.12, d = 60 + rnd() * 8; k.ring(a, d, bankY(d)); if (i % 2) { k.put(solid, cyl(0.04, 0.04, 2.3, 5), 0, 1.1, 0, 0xf3e4c4, 0.12); k.put(i % 4 === 1 ? red : teal, new THREE.ConeGeometry(1.35, 0.65, 9, 1, true), 0, 2.3, 0.2, 0xffffff, 0.12); } else k.put(solid, box(1.9, 0.05, 1.3), 0, 0.12, 0, [0xd8503a, 0xf0b53c, 0x2b8a8c][i % 3], 0.19); }
  k.build(scene);

  // ---- greenery: cypresses, flowering bushes along the wall
  const leaves = world.leafG, plant = (geos, list) => { const out = []; for (const [i, x, y, z, s, r] of list) out.push(geos[i].clone().applyMatrix4(M.compose(P.set(x, y, z), Q.setFromEuler(E.set(0, r, 0)), S.setScalar(s)))); const m = new THREE.Mesh(mergeGeometries(out), leaves); scene.add(m); };
  const cyp = canopy([[0, 1.3, 0, 0.8], [0, 2.4, 0, 0.88], [0, 3.6, 0, 0.8], [0, 4.7, 0, 0.62], [0, 5.7, 0, 0.42], [0, 6.4, 0, 0.24]], 46, 0.3, 0x173f38, 0x6f9a48), F = [0xff7a66, 0xffd65a, 0xfff6e0, 0xf58ab4], bush = [0, 1, 2].map(i => canopy([[0, 0.55, 0, 0.8], [0.8, 0.45, 0.1, 0.62], [-0.8, 0.45, 0, 0.65], [0.2, 0.95, 0, 0.5]], 34, 0.26, 0x2a6a44, 0xb4cf58, [[F[i], F[(i + 1) % 4]], 0.34]));
  const cl = [], bl = []; for (let a = -2.7; a < 2.72; a += 0.052) { if (rnd() < 0.34) continue; const d = 70.7 + rnd() * 0.7; bl.push([rnd() * 3 | 0, cos(a) * d, TERRACE, sin(a) * d, 0.85 + rnd() * 0.6, rnd() * 6]); } for (const a of [-0.34, -0.36, -1.12, -1.15, -1.18, 1.36, 1.4, 0.7, 2.28, 2.31, 2.34, 2.66, 2.7, -2.66, -2.62, -2.2]) { const d = 82.5 + rnd() * 2; cl.push([0, cos(a) * d, TERRACE, sin(a) * d, 1.5 + rnd() * 0.5, rnd() * 6]); } for (let i = 0; i < 26; i++) { const a = -2.7 + i * 0.208, d = 99 + (i % 2) * 17; cl.push([0, cos(a) * d, d > 110 ? 11.5 : 6.6, sin(a) * d, 1.2 + rnd() * 0.6, i]); }
  plant([cyp], cl); plant(bush, bl);

  // ---- scoreboard beside the sea-end stand, kept up to date from the match
  const c = document.createElement('canvas'); c.width = 768; c.height = 384; const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8; world.boardC = c; world.boardT = t;
  for (const a of [PI - 0.415, -0.53]) { const g = new THREE.Group(); g.position.set(cos(a) * 64, 0, sin(a) * 64); g.rotation.y = -a - PI / 2; scene.add(g); const add = (geo, col, x, y, z) => { const m = new THREE.Mesh(geo, typeof col === 'number' ? toon(col) : col); m.position.set(x, y, z); g.add(m); }; for (const s of [-3.6, 3.6]) add(box(0.45, 9, 0.4), 0x343c4c, s, 4.5, -0.3); add(box(10.7, 5.8, 0.5), 0x2a2c3a, 0, 7.2, -0.18); add(box(10.9, 0.16, 0.8), 0x5a6074, 0, 10.14, -0.1); add(new THREE.PlaneGeometry(9.8, 4.9), new THREE.MeshBasicMaterial({ map: t, fog: false }), 0, 7.2, 0.1); }

  // ---- birds
  const bg = new THREE.InstancedBufferGeometry(); bg.setAttribute('position', new THREE.Float32BufferAttribute([0, 0, 0.22, 0, 0, -0.22, 1, 0, -0.16, 0, 0, -0.22, 0, 0, 0.22, -1, 0, -0.16], 3)); const bo = []; for (let i = 0; i < 14; i++) bo.push(rnd() * 6.28, 24 + rnd() * 46, 19 + rnd() * 15, rnd() * 6.28); bg.setAttribute('o', new THREE.InstancedBufferAttribute(new Float32Array(bo), 4));
  const bm = new THREE.ShaderMaterial({ side: THREE.DoubleSide, uniforms: { t: wind, c: { value: new THREE.Color() } }, vertexShader: 'attribute vec4 o;uniform float t;void main(){float a=o.x+t*(3.2/o.y),f=sin(t*7.+o.w)*step(-.2,sin(t*.7+o.w));vec3 p=position*1.1;p.y+=abs(position.x)*(.25+f*.6);float s=sin(a),k=cos(a);vec3 w=vec3(p.x*k-p.z*s,p.y,p.x*s+p.z*k);w+=vec3(k*o.y*1.5-20.,o.z+sin(t*.4+o.w)*2.,s*o.y);gl_Position=projectionMatrix*viewMatrix*vec4(w,1.);}', fragmentShader: 'uniform vec3 c;void main(){gl_FragColor=vec4(c,1.);}' }); world.birdC = bm.uniforms.c.value; const birds = new THREE.Mesh(bg, bm); birds.frustumCulled = false; scene.add(birds);
}
// Rows: batting side, score, overs, note.
export function paintBoard(c, [team, score, ov, note, colour]) {
  const g = c.getContext('2d', { willReadFrequently: true }), W = c.width, H = c.height; g.fillStyle = '#1d2f3f'; g.fillRect(0, 0, W, H); g.fillStyle = colour; g.fillRect(14, 14, W - 28, 100); g.strokeStyle = '#d5e4e6'; g.lineWidth = 6; g.strokeRect(14, 14, W - 28, H - 28); g.fillStyle = '#fff4dc'; g.textAlign = 'center'; g.textBaseline = 'middle'; g.font = 'italic 700 84px "Barlow Condensed",Arial Narrow'; g.fillText(team.toUpperCase(), W / 2, 70);
  const cards = (s, x0, w, h, y) => [...s].forEach((ch, i) => { const x = x0 + i * (w + 8); g.fillStyle = '#fff4dc'; g.beginPath(); g.roundRect(x, y, w, h, 10); g.fill(); g.fillStyle = 'rgba(29,47,63,.16)'; g.fillRect(x, y + h / 2, w, h / 2); g.fillStyle = '#1d2f3f'; g.font = `400 ${h * 0.78}px "Lilita One",Impact`; g.fillText(ch, x + w / 2, y + h / 2 + 4); }); const w = Math.min(92, (W - 80) / score.length - 8); cards(score, (W - score.length * (w + 8) + 8) / 2, w, 132, 138); g.fillStyle = '#ffc22e'; g.font = 'italic 700 66px "Barlow Condensed",Arial Narrow'; g.fillText([ov, note].filter(Boolean).join('   '), W / 2, 322, W - 70);
}
