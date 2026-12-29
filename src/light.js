// One lighting rule for everything: drifting leaf and cloud shade falls on players, pitch, grass and stands alike.
// It is added to three.js's own lighting code, so every lit material gets it without being told.
import * as THREE from 'three';
const N = 512, wrap = v => ((v % N) + N) % N; let seed = 5; const rnd = () => { seed = (seed * 16807) % 2147483647; return seed / 2147483647; };
// R: broad patches of shade. G: leaf-sized breakup along their edges. B: soft paint mottling. All tile seamlessly.
function shadeMap() {
  const layer = (n, r0, r1, a) => { const c = document.createElement('canvas'); c.width = c.height = N; const g = c.getContext('2d', { willReadFrequently: true }); g.fillStyle = '#808080'; g.fillRect(0, 0, N, N); for (let i = 0; i < n; i++) { const x = rnd() * N, y = rnd() * N, r = r0 + rnd() * (r1 - r0), v = i % 2 ? 255 : 0; for (const dx of [-N, 0, N]) for (const dy of [-N, 0, N]) { if (x + dx + r < 0 || x + dx - r > N || y + dy + r < 0 || y + dy - r > N) continue; const q = g.createRadialGradient(x + dx, y + dy, 0, x + dx, y + dy, r); q.addColorStop(0, `rgba(${v},${v},${v},${a})`); q.addColorStop(1, `rgba(${v},${v},${v},0)`); g.fillStyle = q; g.fillRect(x + dx - r, y + dy - r, r * 2, r * 2); } } return g.getImageData(0, 0, N, N).data; };
  const a = layer(90, 50, 130, 0.5), b = layer(5200, 4, 13, 0.62), c = layer(900, 14, 44, 0.3), d = new Uint8Array(N * N * 4); for (let i = 0; i < d.length; i += 4) { d[i] = a[i]; d[i + 1] = b[i]; d[i + 2] = c[i]; d[i + 3] = 255; }
  const t = new THREE.DataTexture(d, N, N); t.wrapS = t.wrapT = THREE.RepeatWrapping; t.minFilter = THREE.LinearMipmapLinearFilter; t.magFilter = THREE.LinearFilter; t.generateMipmaps = true; t.needsUpdate = true; t.clone = () => t; return t; // shared by every material
}
void wrap;
// Shade of the boundary trees, drawn once in plan: leafy pools on the outfield that taper towards the pitch, which stays in the sun.
export const FIELD = 124; const treeMap = () => {
  const W = 2048, c = document.createElement('canvas'); c.width = c.height = W; const g = c.getContext('2d', { willReadFrequently: true }), P = W / FIELD, X = v => (v / FIELD + 0.5) * W; g.fillStyle = '#000'; g.fillRect(0, 0, W, W);
  const leafy = (x, z, l, w, a) => { const ux = Math.cos(a), uz = Math.sin(a), N = Math.round(l * w * 1.7); g.fillStyle = 'rgba(255,255,255,.5)'; for (let i = 0; i < N; i++) { const ang = i * 2.39996, q = Math.sqrt((i + 0.5) / N), t = Math.cos(ang) * q, s = Math.sin(ang) * q * (1 - 0.3 * t), cx = x + ux * t * l - uz * s * w, cz = z + uz * t * l + ux * s * w, r = (1.15 - q * 0.5) * (0.7 + rnd() * 0.5); for (let k = 0; k < 40 * r; k++) { const b = rnd() * 6.283, d = Math.pow(rnd(), 0.62) * r, px = cx + Math.cos(b) * d * 1.2, pz = cz + Math.sin(b) * d * 0.9; g.beginPath(); g.ellipse(X(px), X(pz), (0.13 + rnd() * 0.2) * P, (0.07 + rnd() * 0.09) * P, a + (rnd() - 0.5) * 2.4, 0, 7); g.fill(); } } };
  // long evening shade of roofs and masts: a tapering band with soft sides
  const band = (x0, z0, w0, x1, z1, w1) => { for (let k = 0; k < 7; k++) { const e = 0.5 - k * 0.13, dx = x1 - x0, dz = z1 - z0, L = Math.hypot(dx, dz), nx = -dz / L, nz = dx / L; g.fillStyle = 'rgba(255,255,255,.2)'; g.beginPath(); const n = 22; for (let i = 0; i <= n; i++) { const t = i / n, w = (w0 + (w1 - w0) * t + e + Math.sin(i * 2.1 + x0) * 0.16) * Math.min(1, t * 3.2 + 0.05); g.lineTo(X(x0 + dx * t + nx * w), X(z0 + dz * t + nz * w)); } for (let i = n; i >= 0; i--) { const t = i / n, w = (w0 + (w1 - w0) * t + e + Math.sin(i * 1.7 + z0) * 0.16) * Math.min(1, t * 3.2 + 0.05); g.lineTo(X(x0 + dx * t - nx * w), X(z0 + dz * t - nz * w)); } g.fill(); } };
  // Laid out for the batting camera: leafy pools on the left, long bands on the right. The bowling end sees the same picture turned half round.
  // [x, z, half length, half width, direction]
  for (const q of [[3.2, 8.6, 5.6, 3.4, -1.35], [0.4, 6.2, 3.6, 1.4, -1.25], [6.4, 11.6, 4.4, 3, -1.2], [-9, 13, 7, 1.9, -1.2], [-16, 18, 9, 2.4, -1.2], [11, 8.4, 2.2, 1.2, -1.2], [-34, 25, 10, 2.8, -0.3], [-38, -25, 10, 3, 0.35], [-20, 34, 12, 4, -0.3], [-14, -34, 13, 4, 0.25], [18, 38, 12, 4, 0.3], [20, -37, 12, 4, -0.2]]) leafy(...q);
  // [from x, z, half width, to x, z, half width]
  for (const q of [[21, -14, 2.5, -1, -3, 0.25], [12, -19, 1.5, -14, -7.4, 0.25], [2, -26, 2, -30, -13, 0.4], [16, -5.4, 1.4, 9.5, -3.6, 0.3], [-10, -31, 1.8, -42, -18, 0.4]]) band(...q);
  const t = new THREE.CanvasTexture(c); t.minFilter = THREE.LinearMipmapLinearFilter; t.anisotropy = 4; t.clone = () => t; return t;
};
export const SUN = [-24, 21, 19];
export const shade = { map: { value: shadeMap() }, tree: { value: treeMap() }, p: { value: new Float32Array([0, 0, 1, 0]) }, lane: { value: new Float32Array(2) } }; // lane[0]: 1 on the street. Arrays, because three.js copies plain numbers when a material is first built and they would then never change again.
// p: drift x, drift z, strength, spare
for (const k of ['lambert', 'toon']) { THREE.ShaderLib[k].uniforms.uShadeMap = shade.map; THREE.ShaderLib[k].uniforms.uTree = shade.tree; THREE.ShaderLib[k].uniforms.uShadeP = shade.p; THREE.ShaderLib[k].uniforms.uLaneV = shade.lane; }
// Players are the only jointed things here and each point belongs to exactly one joint, so one lookup is enough instead of four.
const C = THREE.ShaderChunk; C.skinbase_vertex = '#ifdef USE_SKINNING\n mat4 joint = bindMatrixInverse * getBoneMatrix( skinIndex.x );\n#endif'; C.skinnormal_vertex = '#ifdef USE_SKINNING\n objectNormal = ( joint * vec4( objectNormal, 0. ) ).xyz;\n#endif'; C.skinning_vertex = '#ifdef USE_SKINNING\n transformed = ( joint * vec4( transformed, 1. ) ).xyz;\n#endif';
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
 C.lights_pars_begin = 'uniform sampler2D uShadeMap,uTree;uniform vec4 uShadeP;uniform vec2 uLaneV;\n#define uLane uLaneV.x\n' + C.lights_pars_begin;
const at = 'getDirectionalLightInfo( directionalLight, directLight );'; if (!C.lights_fragment_begin.includes(at)) console.warn('shade: lighting code changed');
C.lights_fragment_begin = C.lights_fragment_begin.replace(at, at + `
		{ vec3 wp = transpose( mat3( viewMatrix ) ) * ( - vViewPosition ) + cameraPosition; vec2 sq = wp.xz + vec2( 1.143, -.905 ) * wp.y; float big = texture2D( uShadeMap, ( sq + uShadeP.xy ) / 62. ).r, leaf = texture2D( uShadeMap, ( sq + uShadeP.xy * .6 ) / 15. ).g;
		sq *= 1. - 2. * uLaneV.y; float open; if ( uLane > .5 ) open = smoothstep( .43, .51, texture2D( uShadeMap, sq / 23. + .31 ).r + .01 + ( texture2D( uShadeMap, sq / 6.5 ).g - .5 ) * .42 ); else { 
		#ifdef TOON
		float tr = textureLod( uTree, sq * vec2( 1., -1. ) / 124. + .5, 5.5 ).r * .8; leaf = .5; // one soft tone on people and props: no leaf patterns across faces and clothes
		#else
		float tr = texture2D( uTree, sq * vec2( 1., -1. ) / 124. + .5 ).r; tr += ( texture2D( uShadeMap, sq / 4.7 ).g - .5 ) * .3 * smoothstep( .02, .2, tr ) * smoothstep( 1., .8, tr );
		#endif
		 open = ( 1. - smoothstep( .2, .66, tr ) ) * mix( .7, 1., smoothstep( .4, .54, big + .07 ) ); } float out_ = length( wp.xz ) * ( 1. - uLane ); directLight.color *= 1. - uLane * uShadeP.w * .16; directLight.color *= mix( 1., open, uShadeP.z * ( 1. - .55 * smoothstep( 56., 72., out_ ) ) ) * mix( 1., .16, uShadeP.w * smoothstep( 57., 74., out_ ) ); }`);
// Sunlit turf goes pale lime while shaded turf stays deep and cool; shared by the lawn and the blades standing on it.
export const turfSun = f => f.replace('#include <opaque_fragment>', '{ vec3 wg=transpose(mat3(viewMatrix))*(-vViewPosition)+cameraPosition; float sh=texture2D(uShadeMap,wg.xz/vec2(21.,33.)+.13).r*.65+texture2D(uShadeMap,wg.xz/vec2(7.,11.)).r*.35; outgoingLight*=mix(.74,1.3,smoothstep(.36,.64,sh))*mix(1.,.74,smoothstep(1.,-9.,wg.z*(1.-2.*uLaneV.y))*(1.-uLane)*(1.-uShadeP.w)); outgoingLight+=diffuseColor.rgb*vec3(.03,.1,.17)*(1.-uShadeP.w)*(1.-uLane)*smoothstep(.2,.04,outgoingLight.g); }\n outgoingLight*=mix(vec3(1.),mix(vec3(1.46,1.3,.8),vec3(1.12,1.08,.96),uLane),smoothstep(.07,.3,outgoingLight.g)*(1.-uShadeP.w))*mix(vec3(1.),mix(vec3(.82,1.42,.86),vec3(2.3,2.75,.8),smoothstep(.035,.15,outgoingLight.g)),uLane*uShadeP.w);outgoingLight.r=min(outgoingLight.r,outgoingLight.g*.93);\n#include <opaque_fragment>');
// Bounce light for the scenery: by day a share of the painted colour shows even on the side away from the sun.
export const sunny = (m, k) => { m.onBeforeCompile = s => { s.uniforms.uDay = shade.p; s.fragmentShader = 'uniform vec4 uDay;\n' + s.fragmentShader.replace('#include <opaque_fragment>', `outgoingLight+=diffuseColor.rgb*vec3(1.05,1.,.92)*${k.toFixed(3)}*(1.-uDay.w);\n#include <opaque_fragment>`); }; m.customProgramCacheKey = () => 'sunny' + k; return m; };
