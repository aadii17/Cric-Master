// One lighting rule for everything: leaf and cloud shade falls on players, pitch, grass and stands alike.
// It is added to three.js's own lighting code, so every lit material gets it without being told.
import * as THREE from 'three';
const N = 512; let seed = 5; const rnd = () => { seed = (seed * 16807) % 2147483647; return seed / 2147483647; };

// ---------- colour: the last paint pass bends every colour (contrast, warm sun, cool shade). want() works backwards: the light value that shows up on screen as exactly this colour.
const lin = v => (v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4), mix = (a, b, k) => a + (b - a) * k, step = (a, b, v) => { v = Math.min(1, Math.max(0, (v - a) / (b - a))); return v * v * (3 - 2 * v); }, lum = c => 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2];
export const hexLin = h => { const n = parseInt(h.slice(1), 16); return [n >> 16, n >> 8 & 255, n & 255].map(v => lin(v / 255)); };
function grade(q, n, dof) { // the same sums as paint.js, for a flat colour
  const p = mix(mix(0.96, 0.79, dof), 1, n); let c = q.map(v => Math.pow(Math.max(v, 0), p)); const l = lum(c), gn = step(-0.16, 0, c[1] - c[0]); c[2] += Math.max(Math.min(c[0], c[1]) - c[2], 0) * gn * mix(mix(0.17, 0.12, dof), 0.03, n); const sat = mix(1.2, 1.16, Math.max(dof * 0.6, n)); c = c.map(v => l + (v - l) * sat);
  const w = step(0.04, 0.42, l), cool = [mix(0.82, 0.76, dof), mix(0.98, 0.84, dof), mix(1.2, 1.36, dof)], warm = [1.04, 1.01, 0.955]; c = c.map((v, i) => { v *= mix(mix(cool[i], warm[i], w), 1, n * 0.6); return v / (1 + Math.max(v - 0.7, 0) * 0.6); });
  const s = Math.sqrt(Math.min(1, Math.max(1e-4, lum(c)))), k = mix(s, s * s * (3 - 2 * s), mix(0.5, 0.25, Math.max(n, dof * 0.7))), m = Math.min(k * k / (s * s), 1.35) * 1.03; return c.map(v => Math.max(0, v * m));
}
export const want = (hex, n = 0, dof = 0) => { const t = hexLin(hex); let x = t.slice(); for (let i = 0; i < 60; i++) { const y = grade(x, n, dof); x = x.map((v, k) => Math.min(6, Math.max(1e-4, v * Math.min(1.6, Math.max(0.6, (t[k] + 1e-3) / (y[k] + 1e-3)))))); } return x; };
// The same as a canvas colour, for pictures that are shown as they are painted.
export const paintHex = (hex, n, dof) => '#' + want(hex, n, dof).map(v => Math.round(255 * Math.min(1, v <= 0.0031308 ? v * 12.92 : 1.055 * v ** (1 / 2.4) - 0.055)).toString(16).padStart(2, '0')).join('');
// A paint box: a row of colours from deepest shade to brightest light, one row for each time of day.
export class Ramp { constructor(day, night, dusk) { this.day = day.flatMap(h => want(h)); this.night = night.flatMap(h => want(h, 1, 0)); this.dusk = dusk ? dusk.flatMap(h => want(h, 0.3, 1)) : this.night; this.u = { value: new Float32Array(this.day) }; Ramp.all.add(this); } at(n, dusk) { const o = dusk ? this.dusk : this.night; for (let i = 0; i < this.day.length; i++) this.u.value[i] = mix(this.day[i], o[i], n); } }
Ramp.all = new Set();

// ---------- soft patches. R: broad patches. G: leaf-sized breakup along their edges. B: soft paint mottling. All tile seamlessly.
function shadeMap() {
  const layer = (n, r0, r1, a) => { const c = document.createElement('canvas'); c.width = c.height = N; const g = c.getContext('2d', { willReadFrequently: true }); g.fillStyle = '#808080'; g.fillRect(0, 0, N, N); for (let i = 0; i < n; i++) { const x = rnd() * N, y = rnd() * N, r = r0 + rnd() * (r1 - r0), v = i % 2 ? 255 : 0; for (const dx of [-N, 0, N]) for (const dy of [-N, 0, N]) { if (x + dx + r < 0 || x + dx - r > N || y + dy + r < 0 || y + dy - r > N) continue; const q = g.createRadialGradient(x + dx, y + dy, 0, x + dx, y + dy, r); q.addColorStop(0, `rgba(${v},${v},${v},${a})`); q.addColorStop(1, `rgba(${v},${v},${v},0)`); g.fillStyle = q; g.fillRect(x + dx - r, y + dy - r, r * 2, r * 2); } } return g.getImageData(0, 0, N, N).data; };
  const a = layer(90, 50, 130, 0.5), b = layer(5200, 4, 13, 0.62), c = layer(900, 14, 44, 0.3), d = new Uint8Array(N * N * 4); for (let i = 0; i < d.length; i += 4) { d[i] = a[i]; d[i + 1] = b[i]; d[i + 2] = c[i]; d[i + 3] = 255; }
  const t = new THREE.DataTexture(d, N, N); t.wrapS = t.wrapT = THREE.RepeatWrapping; t.minFilter = THREE.LinearMipmapLinearFilter; t.magFilter = THREE.LinearFilter; t.generateMipmaps = true; t.needsUpdate = true; t.clone = () => t; return t; // shared by every material
}

// ---------- shade of the trees and roofs around the ground, drawn once in plan. Red is the batting end's afternoon, green the bowling end's.
// The plan is stretched so that most of its detail lies on the grass nearest the camera.
const MAP = { x: [3, 12, -62, 62], z: [0, 8, -62, 62] }, asinh = Math.asinh, spread = ([c, s, a, b]) => { const A = asinh((a - c) / s), B = asinh((b - c) / s); return { f: v => (asinh((v - c) / s) - A) / (B - A), g: `(asinh((v-${c.toFixed(1)})/${s.toFixed(1)})-(${A.toFixed(5)}))/${(B - A).toFixed(5)}` }; }, SX = spread(MAP.x), SZ = spread(MAP.z);
// Both match cameras, and the place on the grass that a point of the picture looks at (picture size 1784 x 882).
export const LENS = { bat: { eye: [15.7, 1.94, 0.05], at: [-2, 0.558, -0.05], fov: 36 }, bowl: { eye: [-24, 4.86, 0.17], at: [6, 0.345, 0.1], fov: 20.2 } };
export function ground({ eye, at, fov, w = 1784, h = 882 }) { const f = h / 2 / Math.tan(fov * Math.PI / 360), E = new THREE.Vector3(...eye), F = new THREE.Vector3(...at).sub(E).normalize(), S = F.clone().cross(new THREE.Vector3(0, 1, 0)).normalize(), U = S.clone().cross(F), d = new THREE.Vector3(); return (px, py) => { d.copy(F).addScaledVector(S, (px - w / 2) / f).addScaledVector(U, (h / 2 - py) / f); const t = Math.min(400, E.y / Math.max(1e-3, -d.y)); return [E.x + d.x * t, E.z + d.z * t]; }; }
// The street of the start screen. x counts along it and repeats every L metres; the friends set off at x0; further on it bends gently away to the left. lamps: [place, size]
export const STREET = { L: 51.2, x0: 8, eye: [-5.8, 1.1, -4.3], at: [0.87, 0.68, 0.115], fov: 34, w: 1750, h: 899, lampZ: 1.68, lampH: 3.76, lamps: [[3.4, 0.86], [16.5, 1], [24.55, 0.725], [33.95, 0.57], [46, 0.8]], light: [-5.2, 9] /* the light map covers this strip: from z, width */ };
const BENDS = 0.0535, u0 = 4; export const bend = X => { const u = X - u0; return BENDS * (u + Math.sqrt(u * u + 16)); }; // X: metres ahead of the friends
const BEND = `uniform vec2 uBend;float bendAt(float x){float u=x-uBend.x-${u0.toFixed(1)};return uBend.y*${BENDS}*(u+sqrt(u*u+16.));}\n`;
// from the nearest street lamp to a point (straight street); w: strength of its light there
const LAMP = `vec4 lampTo(vec3 p){ float d=99.,k=1.,e; ${STREET.lamps.map(([x, k]) => `e=mod(p.x-${x.toFixed(2)}+25.6,51.2)-25.6;if(abs(e)<abs(d)){d=e;k=${k.toFixed(2)};}`).join('')} vec3 l=vec3(d,p.y-${STREET.lampH.toFixed(2)}*k,p.z-${STREET.lampZ.toFixed(2)}); return vec4(l,3.2/(1.5+dot(l,l))); }\n`;
export const gladeC = document.createElement('canvas'); gladeC.width = 2048; gladeC.height = 512; // where the low sun reaches the street's ground; painted by street.js
function treeMap() {
  const W = 2048, sheet = () => { const c = document.createElement('canvas'); c.width = c.height = W; const g = c.getContext('2d', { willReadFrequently: true }); g.fillStyle = '#000'; g.fillRect(0, 0, W, W); return [c, g]; };
  // fingers: [left x, y, tip x, y, half height, skew]: leafy masses that run out in points. gaps: [x, y, half width, half height]: sun between the leaves. bands: soft long shade of roofs, [x, top, bottom] along its length.
  const paint = (col, lens, turn, fingers, gaps, bands) => {
    const [c, g] = sheet(), P = ground(lens), at = (px, py) => { const [x, z] = P(px, py); return [SX.f(x * turn) * W, SZ.f(z * turn) * W]; }, poly = l => { g.beginPath(); l.forEach((p, i) => { const q = at(...p); i ? g.lineTo(...q) : g.moveTo(...q); }); g.closePath(); g.fill(); };
    const dab = (x, y, w, h, a = 0) => poly([[-1, 0], [-0.45, 0.72], [0.1, 1], [0.55, 0.5], [1, -0.1], [0.4, -0.55], [-0.1, -1], [-0.6, -0.5]].map(([u, v]) => [x + u * w, y + v * h + u * w * a]));
    // roofs and far trees throw long shade without a hard edge: many thin layers, each a little smaller, running out in points
    for (const b of bands) { const mid = b.map(([x, a, e]) => [x, (a + e) / 2, (e - a) / 2]), at0 = x => { let i = 0; while (i < mid.length - 2 && x > mid[i + 1][0]) i++; const [p, q] = [mid[i], mid[i + 1]], t = (x - p[0]) / (q[0] - p[0]); return [p[1] + (q[1] - p[1]) * t, p[2] + (q[2] - p[2]) * t]; }, x0 = mid[0][0], x1 = mid.at(-1)[0], L = x1 - x0; for (let k = 0; k < 12; k++) { const s = 1.12 - k * 0.028, a0 = x0 < 0 ? x0 - 60 : x0 - 90 + k * 13, up = [], dn = []; for (let i = 0; i <= 26; i++) { const x = a0 + (x1 + 40 - a0) * i / 26, [m, h] = at0(Math.min(Math.max(x, x0), x1)), q = h * s * (x0 < 0 ? 1 : Math.sqrt(Math.min(1, (x - a0) / (L * 0.34 + 90)))) * (x1 > 1700 ? 1 : Math.sqrt(Math.min(1, Math.max(0, (x1 + 40 - x) / (L * 0.4))))), wv = Math.sin(x * 0.021 + m) * h * 0.1 + Math.sin(x * 0.053 + k * 0.3) * h * 0.05; up.push([x, m - q + wv]); dn.push([x, m + q + wv]); } g.fillStyle = col.replace('1)', '.1)'); poly([...up, ...dn.reverse()]); } }
    g.fillStyle = col; for (const [x0, y0, x1, y1, hh] of fingers) { const L = x1 - x0, n = Math.round(L / 9); poly([...Array(14)].map((_, i) => { const t = i / 13; return [x0 + L * t, y0 + (y1 - y0) * t - hh * Math.pow(1 - t, 0.62)]; }).concat([...Array(14)].map((_, i) => { const t = 1 - i / 13; return [x0 + L * t, y0 + (y1 - y0) * t + hh * Math.pow(1 - t, 0.62)]; }))); for (let i = 0; i < n; i++) { const t = Math.pow(rnd(), 0.8), h = hh * Math.pow(1 - t, 0.5), s = rnd() * 2 - 1, k = Math.sqrt((y0 - 200) / 330); dab(x0 + L * t + 14, y0 + (y1 - y0) * t + s * h * 1.08, (13 + rnd() * 34) * k, (1.6 + rnd() * 3.4) * k, 0.03); } }
    g.fillStyle = '#000'; for (const [x, y, w, h] of gaps) { poly([[-1, 0], [-0.5, 0.45], [0.05, 0.5], [0.5, 0.42], [1, 0.1], [0.45, -0.35], [0, -0.55], [-0.55, -0.4]].map(([u, v]) => [x + u * w, y + v * h])); for (let i = 0; i < w / 3; i++) { const u = rnd() * 2 - 1; dab(x + u * w * 0.85, y + (rnd() - 0.5) * h * 1.5 * Math.sqrt(1 - u * u), 7 + rnd() * w * 0.3, 1.2 + rnd() * h * 0.36); } } return c;
  };
  const a = paint('rgba(255,0,0,1)', LENS.bat, 1, [[-60, 452, 278, 456, 11], [-60, 474, 376, 478, 12], [-60, 488, 550, 497, 13], [-60, 506, 592, 516, 14], [-60, 526, 668, 533, 16], [-60, 548, 628, 549, 13], [-60, 562, 460, 560, 13], [-60, 574, 375, 576, 11], [-60, 588, 186, 594, 9], [30, 599, 132, 606, 7], [-60, 520, 210, 520, 62], [-60, 800, 330, 822, 34], [-60, 860, 520, 872, 42], [-60, 905, 760, 905, 26]], [[66, 464, 46, 4], [92, 482, 26, 6], [24, 504, 28, 5], [126, 503, 28, 6], [165, 466, 28, 3], [207, 489, 18, 4], [165, 514, 13, 3], [289, 539, 56, 10], [274, 506, 18, 3], [302, 501, 20, 5], [337, 485, 34, 5], [382, 493, 28, 5], [344, 528, 14, 5], [392, 529, 30, 6], [461, 503, 30, 4], [490, 537, 42, 8], [578, 525, 48, 4], [137, 564, 26, 7], [62, 546, 22, 4], [186, 577, 26, 5], [420, 562, 60, 5], [130, 834, 26, 7], [250, 858, 34, 8]],
    [[[-40, 414, 424], [300, 416, 424], [800, 415, 421]], [[60, 397, 404], [500, 398, 404], [1100, 396, 402]], [[200, 436, 459], [620, 437, 456], [760, 440, 450]], [[980, 414, 421], [1300, 410, 425], [1800, 413, 429]], [[1010, 428, 434], [1300, 437, 450], [1800, 443, 463]], [[1090, 389, 393], [1500, 387, 394], [1820, 388, 396]], [[1058, 482, 520], [1250, 497, 541], [1500, 517, 575], [1800, 552, 615]], [[1500, 476, 487], [1650, 478, 494], [1800, 482, 500]], [[1140, 566, 606], [1240, 584, 690], [1350, 612, 790], [1560, 664, 900], [1800, 725, 1000]]]);
  const b = paint('rgba(0,255,0,1)', LENS.bowl, -1, [[-60, 283, 470, 300, 14], [-60, 300, 588, 327, 20], [-60, 318, 500, 339, 16], [-60, 332, 370, 346, 11], [-60, 382, 110, 387, 11], [-60, 402, 278, 418, 17], [-60, 424, 396, 441, 20], [-60, 450, 508, 468, 24], [-60, 474, 590, 489, 24], [-60, 500, 676, 514, 26], [-60, 524, 698, 535, 26], [-60, 546, 624, 561, 24], [-60, 556, 424, 552, 24], [-60, 566, 312, 562, 24], [-60, 592, 212, 586, 26], [-60, 632, 246, 622, 26], [-60, 662, 340, 656, 24], [-60, 700, 455, 694, 22], [60, 716, 330, 716, 16], [-60, 560, 330, 560, 90]], [[40, 415, 42, 7], [124, 424, 40, 9], [134, 470, 38, 7], [245, 433, 48, 9], [388, 482, 66, 11], [276, 531, 96, 13], [340, 545, 70, 12], [37, 528, 36, 11], [156, 556, 38, 7], [230, 573, 74, 12], [18, 598, 24, 8], [168, 646, 34, 7], [556, 526, 34, 6], [450, 545, 46, 8], [250, 632, 40, 8], [70, 708, 60, 12], [470, 518, 26, 4]],
    [[[-40, 229, 246], [420, 232, 252], [900, 236, 256], [1300, 240, 262], [1820, 238, 266]], [[-40, 254, 264], [300, 262, 274], [560, 268, 278], [900, 270, 280]], [[520, 284, 294], [900, 268, 276], [1400, 274, 292], [1820, 284, 306]], [[700, 316, 330], [980, 308, 366], [1400, 322, 370], [1820, 336, 396]], [[1050, 372, 412], [1240, 414, 456], [1390, 452, 520], [1560, 510, 606], [1820, 540, 650]], [[1060, 468, 520], [1200, 478, 540], [1330, 498, 556]], [[1500, 420, 440], [1640, 424, 452], [1820, 430, 470]], [[1080, 560, 700], [1240, 596, 800], [1450, 668, 900], [1600, 716, 940], [1820, 742, 1000]]]);
  const [c, g] = sheet(); g.globalCompositeOperation = 'lighter'; g.drawImage(a, 0, 0); g.drawImage(b, 0, 0); const t = new THREE.CanvasTexture(c); t.minFilter = THREE.LinearMipmapLinearFilter; t.anisotropy = 8; t.clone = () => t; return t;
}

export const SUN = [-24, 21, 19]; // seen from the batting end; the bowling end gets the same sun turned half round, so both views are lit from the same side
const gladeT = new THREE.CanvasTexture(gladeC); gladeT.wrapS = THREE.RepeatWrapping; gladeT.anisotropy = 8; gladeT.clone = () => gladeT; export const gladeDone = () => { gladeT.needsUpdate = true; };
export const shade = { bend: { value: new Float32Array(2) }, glade: { value: gladeT }, map: { value: shadeMap() }, tree: { value: treeMap() }, p: { value: new Float32Array([0, 0, 1, 0]) }, lane: { value: new Float32Array(2) } }; // lane[0]: 1 on the street, lane[1]: 1 at the bowling end. Arrays, because three.js copies plain numbers when a material is first built and they would then never change again.
// p: drift x, drift z, strength, night
export const sunUniforms = s => { s.uShadeMap = shade.map; s.uTree = shade.tree; s.uShadeP = shade.p; s.uLaneV = shade.lane; s.uGlade = shade.glade; s.uBend = shade.bend; return s; };
for (const k of ['lambert', 'toon']) sunUniforms(THREE.ShaderLib[k].uniforms); THREE.ShaderLib.basic.uniforms.uBend = shade.bend;
// How much sun reaches a point of the ground (0 to 1). Used by the lit materials per pixel and by the grass per blade.
export const SUNLIT = (tex, soft = '') => `uniform sampler2D uShadeMap,uTree,uGlade;uniform vec4 uShadeP;uniform vec2 uLaneV;
${LAMP}
#define uLane uLaneV.x
float mapX(float v){return ${SX.g};} float mapZ(float v){return ${SZ.g};}
float sunOpen(vec2 sq){ float o; if(uLane>.5){ float gl=${tex}(uGlade,vec2(sq.x/51.2,1.-(sq.y-(${STREET.light[0].toFixed(1)}))/${STREET.light[1].toFixed(1)})${soft}).r; o=smoothstep(.4,.62,gl+(${tex}(uShadeMap,sq/vec2(6.1,2.9)${soft}).g-.5)*.62*smoothstep(.02,.3,gl)*smoothstep(1.02,.7,gl)); } else { float big=${tex}(uShadeMap,(sq+uShadeP.xy)/62.${soft}).r; sq*=1.-2.*uLaneV.y; vec2 tt=${tex}(uTree,vec2(mapX(sq.x),1.-mapZ(sq.y))${soft}).rg; float tr=mix(tt.r,tt.g,uLaneV.y); tr+=(${tex}(uShadeMap,sq/vec2(1.9,3.7)${soft}).g-.5)*.34*smoothstep(.03,.3,tr)*smoothstep(1.,.7,tr); o=(1.-.5*smoothstep(.04,.6,tr)-.5*smoothstep(.62,.82,tr))*mix(.86,1.,smoothstep(.4,.54,big+.07)); } return o; }
`;
// Players are the only jointed things here. A point follows at most two joints: skinIndex holds both and the share of the first.
const C = THREE.ShaderChunk; C.skinbase_vertex = '#ifdef USE_SKINNING\n float js = skinIndex.z / 255.; mat4 joint = bindMatrixInverse * ( getBoneMatrix( skinIndex.x ) * js + getBoneMatrix( skinIndex.y ) * ( 1. - js ) );\n#endif'; C.skinnormal_vertex = '#ifdef USE_SKINNING\n objectNormal = ( joint * vec4( objectNormal, 0. ) ).xyz;\n#endif'; C.skinning_vertex = '#ifdef USE_SKINNING\n transformed = ( joint * vec4( transformed, 1. ) ).xyz;\n#endif';
 // Shadow edges: four neighbouring points blended smoothly are enough for turf and scenery; people get a wider, softer blend so the line on their clothes is clean.
{ const k = 'shadowmap_pars_fragment', a = C[k].indexOf('#if defined( SHADOWMAP_TYPE_PCF )'), b = C[k].indexOf('#elif defined( SHADOWMAP_TYPE_PCF_SOFT )', a); if (a < 0 || b < 0) console.warn('shadow: code changed'); else C[k] = C[k].slice(0, a) + `#if defined( SHADOWMAP_TYPE_PCF )
	vec2 ts = 1. / shadowMapSize, su = shadowCoord.xy * shadowMapSize - .5, sf = fract( su ); su = ( floor( su ) + .5 ) * ts;
	#ifdef TOON
	shadow = 0.; for ( int y = -1; y < 3; y ++ ) for ( int x = -1; x < 3; x ++ ) shadow += texture2DCompare( shadowMap, su + vec2( float( x ), float( y ) ) * ts, shadowCoord.z ) * ( x < 0 ? 1. - sf.x : x > 1 ? sf.x : 1. ) * ( y < 0 ? 1. - sf.y : y > 1 ? sf.y : 1. );
	shadow /= 9.;
	#else
	shadow = mix( mix( texture2DCompare( shadowMap, su, shadowCoord.z ), texture2DCompare( shadowMap, su + vec2( ts.x, 0. ), shadowCoord.z ), sf.x ), mix( texture2DCompare( shadowMap, su + vec2( 0., ts.y ), shadowCoord.z ), texture2DCompare( shadowMap, su + ts, shadowCoord.z ), sf.x ), sf.y );
	#endif
` + C[k].slice(b); }
C.common += '\n' + BEND; C.project_vertex = C.project_vertex.replace('mvPosition = modelViewMatrix * mvPosition;', 'float bx = ( modelMatrix * mvPosition ).x; mvPosition = modelViewMatrix * mvPosition; if ( uBend.y > 0. ) mvPosition.xyz -= viewMatrix[ 2 ].xyz * bendAt( bx );'); if (!C.project_vertex.includes('bendAt')) console.warn('bend: vertex code changed');
C.lights_pars_begin = SUNLIT('texture2D') + C.lights_pars_begin;
const at = 'getDirectionalLightInfo( directionalLight, directLight );'; if (!C.lights_fragment_begin.includes(at)) console.warn('shade: lighting code changed');
C.lights_fragment_begin = 'float openL = 1.;\n' + C.lights_fragment_begin.replace(at, at + `
		{ vec3 wp = transpose( mat3( viewMatrix ) ) * ( - vViewPosition ) + cameraPosition; wp.z += bendAt( wp.x ); vec2 sq = wp.xz + ( uLane > .5 ? vec2( - 1.7, .2 ) : vec2( 1.143, -.905 ) * ( 1. - 2. * uLaneV.y ) ) * wp.y; float open;
		#ifdef TOON
		if ( uLane > .5 ) open = 1.; else { vec2 s2 = sq * ( 1. - 2. * uLaneV.y ), tt = textureLod( uTree, vec2( mapX( s2.x ), 1. - mapZ( s2.y ) ), 5. ).rg; open = 1. - .8 * smoothstep( .2, .7, mix( tt.r, tt.g, uLaneV.y ) ); } // one soft tone on people and props: no leaf patterns across faces and clothes
		#else
		open = sunOpen( sq );
		#endif
		openL = open; float out_ = length( wp.xz ) * ( 1. - uLane ); /* on the street each paint mixes sun patches and cast shadows itself */ directLight.color *= mix( 1., open, ( 1. - uLane ) * uShadeP.z * ( 1. - .55 * smoothstep( 56., 72., out_ ) ) ) * mix( 1., .16, uShadeP.w * smoothstep( 57., 74., out_ ) ); }`) + `
vec3 lampL = vec3( 0. );
#if NUM_DIR_LIGHTS > 0
	if ( uLane * uShadeP.w > .01 ) { // everything near a street lamp is warmed by it
		vec3 wp = transpose( mat3( viewMatrix ) ) * ( - vViewPosition ) + cameraPosition; wp.z += bendAt( wp.x ); vec4 lp = lampTo( wp ); lampL = diffuseColor.rgb * vec3( 1., .56, .2 ) * uShadeP.w * ( .35 + .65 * max( dot( normal, normalize( mat3( viewMatrix ) * - lp.xyz ) ), 0. ) ) * lp.w; reflectedLight.directDiffuse += lampL;
	}
#endif`;

// ---------- grass paint, shared by the lawn and the blades that stand on it: one tone from deep blue-green shade to straw-yellow tips
export const TURF = `uniform vec3 uTurf[6];uniform vec2 lo; // lo: under the camera
vec3 turfCol(float t){ vec3 c=mix(uTurf[0],uTurf[1],smoothstep(-.02,.2,t)); c=mix(c,uTurf[2],smoothstep(.2,.44,t)); c=mix(c,uTurf[3],smoothstep(.42,.68,t)); c=mix(c,uTurf[4],smoothstep(.66,.9,t)); return mix(c,uTurf[5],smoothstep(.92,1.2,t)); }
// ground tone before any blade is drawn: open = sun, band = mown bands and worn patches, w = place
float turfTone(float open,float band,vec2 w,vec4 soft){ float s=1.-2.*uLaneV.y, left=smoothstep(-15.,7.,w.y*s+(w.x*s)*.16)+smoothstep(4.,-20.,w.x*s)*smoothstep(-2.,14.,w.y*s)*.7; float m=soft.r*.6+soft.b*.4-.5,far=smoothstep(9.,34.,distance(w,lo)); return mix(.2+m*.34+band*.2+far*.12, mix(.62,.82,left)+far*.1+m*.62+band*.42, open); }
`;
export const BENDGL = BEND;
export const turf = new Ramp(['#0d2c22', '#1c4530', '#3a6620', '#6e8d23', '#a9b22a', '#ded840'], ['#071b26', '#0d2f30', '#174a34', '#2c6a3a', '#5c9246', '#a9c26a'], ['#14251f', '#23422a', '#3c5c29', '#687f2a', '#a3a82a', '#eee138']);
// Bounce light for the scenery: by day a share of the painted colour shows even on the side away from the sun.
export const sunny = (m, k) => { m.onBeforeCompile = s => { s.uniforms.uDay = shade.p; s.fragmentShader = 'uniform vec4 uDay;\n' + s.fragmentShader.replace('#include <opaque_fragment>', `outgoingLight+=diffuseColor.rgb*vec3(1.05,1.,.92)*${k.toFixed(3)}*(1.-uDay.w);\n#include <opaque_fragment>`); }; m.customProgramCacheKey = () => 'sunny' + k; return m; };
