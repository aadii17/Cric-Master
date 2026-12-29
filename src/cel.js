// The players' paint: two clean tones with a soft edge, a sunlit rim, drawn fold lines, and an even dark outline.
import * as THREE from 'three'; import { want } from './light.js';
const grad = new THREE.DataTexture(new Uint8Array([128, 128, 128, 255, 158, 158, 158, 255, 255, 255, 255, 255, 255, 255, 255, 255]), 4, 1); grad.minFilter = grad.magFilter = THREE.NearestFilter; grad.needsUpdate = true;
export const toon = (color, o = {}) => new THREE.MeshToonMaterial({ color, gradientMap: grad, ...o });
// colours are given as they should look on screen in full sun; with a ~ in front, as they should look on the evening street
const cache = new Map(); export const paint = c => { const k = typeof c === 'string' ? c : '#' + new THREE.Color(c).getHexString(); if (!cache.has(k)) cache.set(k, k[0] === '~' ? want(k.slice(1), 0.3, 1) : want(k)); return cache.get(k); }, tone = (c, k) => paint(c).map(v => v * k);
// light and shade of the hour, and the colour of the rim
export const look = { uLit: { value: new THREE.Vector3(1, 1, 1) }, uShd: { value: new THREE.Vector3(1, 1, 1) }, uRimC: { value: new THREE.Vector3(1, 0.86, 0.6) }, uRim: { value: 0.6 } };

// Outline: the same width on screen near and far, a little finer on small figures.
export const ink = new THREE.MeshBasicMaterial({ side: THREE.BackSide }); ink.color.setRGB(...want('#24171b'));
const WIDE = 'vec4 iq=modelViewMatrix*vec4(transformed,1.); float ppm=projectionMatrix[1][1]*441./max(-iq.z,.1); float iw=mix(.95,1.35,smoothstep(16.,150.,ppm))/ppm; transformed+=NRM*iw/length(modelViewMatrix[0].xyz);';
ink.onBeforeCompile = s => { s.vertexShader = s.vertexShader.replace('#include <project_vertex>', '#ifdef USE_SKINNING\n' + WIDE.replace('NRM', 'normalize(objectNormal)') + '\n#else\n' + WIDE.replace('NRM', 'normalize(normal)') + '\n#endif\n#include <project_vertex>\n vec4 ib=projectionMatrix*vec4(mvPosition.xy,mvPosition.z-iw*1.15,1.); gl_Position.z=ib.z/ib.w*gl_Position.w;'); };
export const inkOf = g => new THREE.Mesh(g, ink);
// gives a plain geometry the attributes this paint reads: one colour, and how much it shines
export const dyed = (g, c, gl = 0) => { const n = g.attributes.position.count, v = paint(c), A = new Float32Array(n * 3), X = new Float32Array(n * 4); for (let i = 0; i < n; i++) { A.set(v, i * 3); X.set([1, -0.06, gl, 0], i * 4); } g.setAttribute('cA', new THREE.BufferAttribute(A, 3)); g.setAttribute('cB', g.attributes.cA); g.setAttribute('aux', new THREE.BufferAttribute(X, 4)); return g; };

// Shadows that fall on people have a soft drawn edge.
const CEL = THREE.ShaderChunk.lights_fragment_begin.replace(/directLight\.color \*= (\( directLight\.visible && receiveShadow \) \? getShadow\( directionalShadowMap[^;]*);/, 'directLight.color *= smoothstep( .3, .7, $1 );'); if (!CEL.includes('smoothstep( .3, .7')) console.warn('cel: shadow code changed');
const SHADE = `
#if NUM_DIR_LIGHTS > 0
{
	vec3 cn=normal, cv=normalize(vViewPosition), sd=directionalLights[0].direction, cl=normalize(sd+vec3(0.,.12+.1*uLane,.85-.5*uLane)), b=diffuseColor.rgb; if(cGl>.9) cl=normalize(sd+vec3(0.,.1,.42));
	float nl=dot(cn,cl), vis=min(mix(1.,clamp(directLight.color.g/max(directionalLights[0].color.g*max(openL,.05),1e-4),0.,1.),smoothstep(.02,.3,dot(cn,sd))),mix(.1,1.,openL)), shiny=step(.9,cGl), edge=mix(.2+(1.-smoothstep(.35,.95,cAo))*.4,.5,shiny), sf=mix(.085,.05,shiny), skin=step(-.75,cGl)*step(cGl,-.25), hair=step(.15,cGl)*step(cGl,.22);
	float k=smoothstep(edge-sf,edge+sf,nl)*smoothstep(.2,.75,vis), wood=step(.25,cGl)*step(cGl,.35), warm=smoothstep(.05,.6,(b.r-b.b)/max(max(b.r,b.b),1e-3)), up=cn.y*.5+.5, top=max(b.r,max(b.g,b.b)), pale=smoothstep(.5,.78,min(b.r,min(b.g,b.b))/max(top,1e-3))*smoothstep(.25,.6,top);
	vec3 sh=(b*mix(mix(vec3(.35,.385,.45),vec3(.6,.44,.37),warm),vec3(.64,.6,.66),pale)+.0025)*uShd*mix(mix(.8,.92,pale),1.14,up)*mix(mix(.5,.66,pale),1.,smoothstep(.1,.85,cAo))*mix(vec3(1.),vec3(.62,.6,.72),hair*uLane), li=b*uLit*(.94+.1*nl)*mix(vec3(.5,.48,.52),vec3(1.),smoothstep(.12,.62,cAo));
	k=max(k,max(wood*.72,max(cFace,skin)*.6)); vec3 c=mix(sh,li,k); float fr=1.-abs(dot(cv,cn)), rm=smoothstep(.56-.05*uLane,.74-.07*uLane,fr)*smoothstep(-.05,.3,dot(cn,sd))*mix(smoothstep(.2,.7,vis),1.,uLane)*mix(smoothstep(.4,.8,cAo),1.,uLane*.7); c=mix(c,b*1.3*uLit+uRimC*mix(.2,.34,uLane)*(1.-hair*.7),rm*uRim*(1.-.45*uLane)); // on the evening street the low sun draws a warm line down that side of everybody
	if(cGl>.05){ float sp=dot(cn,normalize(cl+cv)); c+=(b*b/max(max(b.r,max(b.g,b.b)),1e-3)*.34*smoothstep(.62,.97,sp)*shiny+uRimC*(b*.5+.16)*smoothstep(.972,.999,sp)*mix(.3,.5,shiny))*min(cGl,1.)*smoothstep(.15,.6,vis); }
	outgoingLight=c+lampL;
}
#endif
#include <opaque_fragment>`, PARS = 'uniform vec3 uLit,uShd,uRimC;uniform float uRim;\n';
export const cel = new THREE.MeshToonMaterial({ gradientMap: grad });
cel.onBeforeCompile = s => { Object.assign(s.uniforms, look); s.vertexShader = 'attribute vec3 cA,cB;attribute vec4 aux;varying vec3 vA,vB;varying vec4 vX;\n' + s.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\n vA=cA; vB=cB; vX=aux;');
  s.fragmentShader = 'varying vec3 vA,vB;varying vec4 vX;\n' + PARS + s.fragmentShader.replace('#include <color_fragment>', 'float cAo=vX.x,cGl=vX.z,cFace=0.; { float fw=fwidth(vX.y)*.7+1e-5; diffuseColor.rgb=mix(vA,vB,vX.w>0.?smoothstep(vX.w+fw,vX.w-fw,abs(vX.y)):smoothstep(-fw,fw,vX.y)); }').replace('#include <lights_fragment_begin>', CEL).replace('#include <opaque_fragment>', SHADE); };
cel.customProgramCacheKey = () => 'cel';
// the same paint for things with a picture on them: faces and shirt numbers
export const celMap = (map, sharp) => { const m = new THREE.MeshToonMaterial({ gradientMap: grad, map, transparent: true, alphaTest: 0.06, side: THREE.DoubleSide }); m.onBeforeCompile = s => { Object.assign(s.uniforms, look); s.fragmentShader = PARS + s.fragmentShader.replace('#include <map_fragment>', `vec4 mp=texture2D(map,vMapUv${sharp ? ',' + sharp.toFixed(1) : ''}); diffuseColor*=mp; float cAo=1.,cGl=0.,cFace=${sharp ? '1.' : '0.'};`).replace('#include <lights_fragment_begin>', CEL).replace('#include <opaque_fragment>', SHADE); }; m.customProgramCacheKey = () => 'celmap' + sharp; return m; };
