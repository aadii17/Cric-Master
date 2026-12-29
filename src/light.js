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
export const shade = { map: { value: shadeMap() }, p: { value: new Float32Array([0, 0, 1, 0]) }, lane: { value: new Float32Array(2) } }; // lane[0]: 1 on the street. Arrays, because three.js copies plain numbers when a material is first built and they would then never change again.
// p: drift x, drift z, strength, spare
for (const k of ['lambert', 'toon']) { THREE.ShaderLib[k].uniforms.uShadeMap = shade.map; THREE.ShaderLib[k].uniforms.uShadeP = shade.p; THREE.ShaderLib[k].uniforms.uLaneV = shade.lane; }
// Players are the only jointed things here and each point belongs to exactly one joint, so one lookup is enough instead of four.
const C = THREE.ShaderChunk; C.skinbase_vertex = '#ifdef USE_SKINNING\n mat4 joint = bindMatrixInverse * getBoneMatrix( skinIndex.x );\n#endif'; C.skinnormal_vertex = '#ifdef USE_SKINNING\n objectNormal = ( joint * vec4( objectNormal, 0. ) ).xyz;\n#endif'; C.skinning_vertex = '#ifdef USE_SKINNING\n transformed = ( joint * vec4( transformed, 1. ) ).xyz;\n#endif';
 C.lights_pars_begin = 'uniform sampler2D uShadeMap;uniform vec4 uShadeP;uniform vec2 uLaneV;\n#define uLane uLaneV.x\n' + C.lights_pars_begin;
const at = 'getDirectionalLightInfo( directionalLight, directLight );'; if (!C.lights_fragment_begin.includes(at)) console.warn('shade: lighting code changed');
C.lights_fragment_begin = C.lights_fragment_begin.replace(at, at + `
		{ vec3 wp = transpose( mat3( viewMatrix ) ) * ( - vViewPosition ) + cameraPosition; vec2 sq = wp.xz + vec2( .88, -.68 ) * wp.y; float big = texture2D( uShadeMap, ( sq + uShadeP.xy ) / 62. ).r, leaf = texture2D( uShadeMap, ( sq + uShadeP.xy * .6 ) / 15. ).g;
		float open = smoothstep( .47, .56, big + mix( .1, .06, uLane ) + ( leaf - .5 ) * .3 ); float mid = smoothstep( 13., 4., length( wp.xz * vec2( .7, 1.5 ) )   ) * .62 * ( 1. - uLane ); float out_ = length( wp.xz ) * ( 1. - uLane ); directLight.color *= 1. - uLane * uShadeP.w * .62; directLight.color *= mix( 1., max( open, mid ), uShadeP.z * ( 1. - .55 * smoothstep( 56., 72., out_ ) ) ) * mix( 1., .16, uShadeP.w * smoothstep( 57., 74., out_ ) ); }`);
// Sunlit turf goes pale lime while shaded turf stays deep and cool; shared by the lawn and the blades standing on it.
export const turfSun = f => f.replace('#include <opaque_fragment>', 'outgoingLight*=mix(vec3(1.),mix(vec3(1.5,1.56,1.12),vec3(1.12,1.08,.96),uLane),smoothstep(.07,.3,outgoingLight.g)*(1.-uShadeP.w));outgoingLight.r=min(outgoingLight.r,outgoingLight.g*.93);\n#include <opaque_fragment>');
// Bounce light for the scenery: by day a share of the painted colour shows even on the side away from the sun.
export const sunny = (m, k) => { m.onBeforeCompile = s => { s.uniforms.uDay = shade.p; s.fragmentShader = 'uniform vec4 uDay;\n' + s.fragmentShader.replace('#include <opaque_fragment>', `outgoingLight+=diffuseColor.rgb*vec3(1.05,1.,.92)*${k.toFixed(3)}*(1.-uDay.w);\n#include <opaque_fragment>`); }; m.customProgramCacheKey = () => 'sunny' + k; return m; };
