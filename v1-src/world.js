import * as THREE from 'three'; import { L, W, GW, GH } from './sim.js'; import { toon } from './avatar.js';
let seed = 7; const rnd = () => { seed = (seed * 16807) % 2147483647; return seed / 2147483647; };
const canvas = (w, h, draw, rep) => { const c = document.createElement('canvas'); c.width = w; c.height = h; draw(c.getContext('2d'), w, h); const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8; if (rep) { t.wrapS = t.wrapT = THREE.RepeatWrapping; t.repeat.set(...rep); } return t; };
const add = (p, g, m, x = 0, y = 0, z = 0, cast = true, recv = true) => { const o = new THREE.Mesh(g, m); o.position.set(x, y, z); o.castShadow = cast; o.receiveShadow = recv; p.add(o); return o; };
const box = (w, h, d) => new THREE.BoxGeometry(w, h, d);

export class World {
  constructor(scene) {
    this.scene = scene; this.night = 0; this.glow = []; this.spin = []; this.boats = []; this.flags = [];
    this.sun = new THREE.DirectionalLight(0xffffff, 3); const s = this.sun; s.position.set(-16, 26, 15); s.castShadow = true; s.shadow.mapSize.set(2048, 2048); Object.assign(s.shadow.camera, { left: -30, right: 30, top: 24, bottom: -24, near: 1, far: 80 }); s.shadow.bias = -0.0006; s.shadow.normalBias = 0.03; scene.add(s, s.target);
    this.hemi = new THREE.HemisphereLight(0xffffff, 0x886655, 1.5); scene.add(this.hemi);
    this.sky(); this.court(); this.quay(); this.town(); this.sea(); this.crowd(); this.goals(); this.setNight(false, true);
  }
  sky() {
    this.skyU = { a: { value: new THREE.Color() }, b: { value: new THREE.Color() }, c: { value: new THREE.Color() }, n: { value: 0 } };
    const m = new THREE.ShaderMaterial({ side: THREE.BackSide, depthWrite: false, fog: false, uniforms: this.skyU, vertexShader: 'varying vec3 d;void main(){d=position;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}', fragmentShader: `varying vec3 d;uniform vec3 a,b,c;uniform float n;float h(vec2 p){return fract(sin(dot(p,vec2(41.3,289.1)))*43758.5);}
      void main(){vec3 v=normalize(d);float y=clamp(v.y*2.4,0.,1.);vec3 k=mix(a,b,smoothstep(0.,.32,y));k=mix(k,c,smoothstep(.25,.95,y));vec2 g=floor(v.xy*170.);float s=step(.994,h(g))*smoothstep(.3,.1,length(fract(v.xy*170.)-.5))*n*smoothstep(.12,.4,y);
      vec2 q=v.xy/max(.2,-v.z)-vec2(.42,.42);float moon=smoothstep(.052,.048,length(q))*n*step(v.z,0.);gl_FragColor=vec4(k+s*.8+moon*vec3(1.,.95,.8),1.);
      #include <colorspace_fragment>
      }` });
    const o = new THREE.Mesh(new THREE.SphereGeometry(230, 32, 20), m); o.frustumCulled = false; this.scene.add(o);
    this.cloudMat = new THREE.MeshToonMaterial({ color: 0xffffff, fog: false }); const g = new THREE.IcosahedronGeometry(1, 2); this.clouds = new THREE.Group(); this.scene.add(this.clouds);
    for (let i = 0; i < 9; i++) { const c = new THREE.Group(); for (let k = 0; k < 7; k++) { const p = add(c, g, this.cloudMat, (k - 3) * 4.2, rnd() * 3 + (3 - Math.abs(k - 3)) * 1.6, rnd() * 4, false, false); p.scale.set(4 + rnd() * 2.5, 2.6 + (3 - Math.abs(k - 3)) * 1.1, 3); } c.position.set(-150 + i * 38 + rnd() * 12, 34 + rnd() * 34, -150 - rnd() * 25); c.scale.setScalar(0.8 + rnd() * 0.6); this.clouds.add(c); }
  }
  court() {
    const PX = 48, w = (L * 2 + 6) * PX, h = (W * 2 + 5) * PX;
    const t = canvas(w, h, g => {
      g.fillStyle = '#c9b797'; g.fillRect(0, 0, w, h); g.translate(w / 2, h / 2); g.scale(PX, PX);
      g.fillStyle = '#cf6a48'; g.fillRect(-L, -W, 2 * L, 2 * W);
      g.fillStyle = '#d87954'; for (let i = -5; i < 5; i += 2) g.fillRect(i * 4, -W, 4, 2 * W);
      g.fillStyle = '#2a9d97'; for (const s of [-1, 1]) { g.beginPath(); g.arc(s * L, 0, 6.4, 0, 7); g.save(); g.clip(); g.fillRect(-L, -W, 2 * L, 2 * W); g.restore(); }
      g.beginPath(); g.arc(0, 0, 4, 0, 7); g.fill();
      g.strokeStyle = g.fillStyle = '#fff4dc'; g.lineWidth = 0.13; g.strokeRect(-L + 0.07, -W + 0.07, 2 * L - 0.14, 2 * W - 0.14); g.beginPath(); g.moveTo(0, -W); g.lineTo(0, W); g.stroke(); g.beginPath(); g.arc(0, 0, 4, 0, 7); g.stroke();
      for (const s of [-1, 1]) { g.beginPath(); g.arc(s * L, 0, 6.4, s > 0 ? Math.PI / 2 : -Math.PI / 2, s > 0 ? Math.PI * 1.5 : Math.PI / 2); g.stroke(); g.beginPath(); g.arc(s * (L - 5), 0, 0.14, 0, 7); g.fill(); }
      // a painted gull in the centre circle
      g.lineWidth = 0.42; g.lineCap = 'round'; g.beginPath(); g.moveTo(-2.3, -0.3); g.quadraticCurveTo(-1.2, -1.5, 0, 0.35); g.quadraticCurveTo(1.2, -1.5, 2.3, -0.3); g.stroke();
      for (let i = 0; i < 2600; i++) { g.fillStyle = `rgba(${rnd() < 0.5 ? '70,30,20' : '255,240,215'},${rnd() * 0.1})`; const a = rnd() * 6.3; g.save(); g.translate((rnd() - 0.5) * 2 * L, (rnd() - 0.5) * 2 * W); g.rotate(a); g.fillRect(0, 0, 0.05 + rnd() * 0.9, 0.03 + rnd() * 0.05); g.restore(); }
    });
    const m = add(this.scene, new THREE.PlaneGeometry(L * 2 + 6, W * 2 + 5), toon(0xffffff, { map: t }), 0, 0, 0, false); m.rotation.x = -Math.PI / 2;
    const cols = [0x2f66f0, 0xfff4dc, 0xffc22e, 0xfff4dc], cap = toon(0x23304f);
    const board = (x, z, len, rot, i, hgt) => { const o = add(this.scene, box(len - 0.06, hgt, 0.12), toon(cols[(i + 40) % 4]), x, hgt / 2, z); o.rotation.y = rot; const c = add(this.scene, box(len, 0.07, 0.18), cap, x, hgt + 0.03, z); c.rotation.y = rot; };
    for (let i = -7; i <= 7; i++) { board(i * 2.72, -W - 0.35, 2.72, 0, i, 0.8); board(i * 2.72, W + 0.45, 2.72, 0, i, 0.28); }
    for (const s of [-1, 1]) for (let i = 0; i < 4; i++) for (const e of [-1, 1]) board(s * (L + 0.35), e * (GW + 1.45 + i * 2.45), 2.45, Math.PI / 2, i, 0.8);
  }
  quay() {
    const t = canvas(512, 512, (g, w) => { g.fillStyle = '#b9a78b'; g.fillRect(0, 0, w, w); for (let y = 0; y < 8; y++) for (let x = -1; x < 6; x++) { const k = 150 + rnd() * 46; g.fillStyle = `rgb(${k + 44},${k + 26},${k})`; g.beginPath(); g.roundRect(x * 96 + (y % 2) * 48 + 3, y * 64 + 3, 90, 58, 10); g.fill(); } }, [22, 12]);
    const m = add(this.scene, new THREE.PlaneGeometry(130, 62), toon(0xffffff, { map: t }), 0, -0.03, 6.5, false); m.rotation.x = -Math.PI / 2; add(this.scene, box(130, 4, 1), toon(0x9b8768), 0, -2.06, -24.6);
    const pole = toon(0x23304f), warm = this.lampMat = new THREE.MeshBasicMaterial({ color: 0xfff1c4 }); this.lamps = [];
    for (const x of [-17, -6, 6, 17]) { add(this.scene, new THREE.CylinderGeometry(0.07, 0.11, 5, 8), pole, x, 2.5, -W - 2.2); add(this.scene, new THREE.SphereGeometry(0.28, 14, 10), warm, x, 5.15, -W - 2.2, false, false); const l = new THREE.PointLight(0xffc77a, 0, 26, 1.3); l.position.set(x, 5.4, -W + 0.5); this.scene.add(l); this.lamps.push(l); }
    // bunting between the lamp posts
    const tri = new THREE.Shape([new THREE.Vector2(-0.2, 0), new THREE.Vector2(0.2, 0), new THREE.Vector2(0, -0.45)]), tg = new THREE.ShapeGeometry(tri), fc = [0xff5a3c, 0xfff4dc, 0x2f66f0, 0xffc22e].map(c => new THREE.MeshToonMaterial({ color: c, side: THREE.DoubleSide }));
    const span = (x0, x1) => { const pts = []; for (let i = 0; i <= 20; i++) { const u = i / 20, y = 4.8 - Math.sin(u * Math.PI) * 0.9; pts.push(new THREE.Vector3(x0 + (x1 - x0) * u, y, -W - 2.2)); if (i % 2) { const f = add(this.scene, tg, fc[((i - 1) / 2) % 4], pts[i].x, y, -W - 2.2, false, false); this.flags.push(f); } } this.scene.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), new THREE.LineBasicMaterial({ color: 0x23304f }))); }; span(-17, -6); span(-6, 6); span(6, 17);
    const crate = toon(0xb87a43), rope = toon(0xe9d3a4), pot = toon(0x3c8f86);
    for (const [x, z, k] of [[-25, -10, 3], [-26, -4, 2], [25.5, -11, 3], [26, 5, 2], [-25.5, 8, 2]]) for (let i = 0; i < k; i++) { const o = add(this.scene, box(1.3, 1.1, 1.3), crate, x + (i % 2) * 1.4, 0.55 + (i > 1 ? 1.1 : 0), z + rnd() * 0.3); o.rotation.y = rnd() * 0.4; }
    for (const x of [-22, -11, 0, 11, 22]) { add(this.scene, new THREE.CylinderGeometry(0.28, 0.34, 0.8, 12), pole, x, 0.4, -23.6); const r = add(this.scene, new THREE.TorusGeometry(0.4, 0.09, 6, 14), rope, x, 0.2, -23.6); r.rotation.x = Math.PI / 2; }
    this.leafMat = toon(0x5aa04a); const leaf2 = toon(0x7dbb55), trunk = toon(0x7a5236), ico = new THREE.IcosahedronGeometry(1, 1);
    for (const [x, z, s] of [[-24, -17, 1.2], [-13.5, -17.4, 0.95], [13, -17.4, 0.95], [24.5, -16.5, 1.25], [-29, 2, 1.3], [29.5, -3, 1.3]]) { add(this.scene, box(1.7 * s, 0.7, 1.7 * s), pot, x, 0.35, z); add(this.scene, new THREE.CylinderGeometry(0.12 * s, 0.2 * s, 2.6 * s, 7), trunk, x, 1.6 * s, z); for (let i = 0; i < 9; i++) { const o = add(this.scene, ico, i % 3 ? this.leafMat : leaf2, x + (rnd() - 0.5) * 2.4 * s, (3.2 + rnd() * 1.5) * s, z + (rnd() - 0.5) * 1.8 * s); o.scale.setScalar((0.7 + rnd() * 0.5) * s); o.rotation.set(rnd() * 3, rnd() * 3, 0); } }
  }
  facade(w, h, col, shop) {
    const W_ = 256, H_ = Math.round(256 * h / w), win = []; const cols = Math.max(2, Math.round(w / 1.9)), rows = Math.floor(h / 2.6);
    for (let r = shop ? 1 : 0; r < rows; r++) for (let c = 0; c < cols; c++) win.push([(c + 0.5) / cols * W_, H_ - (r + 0.55) * (H_ / rows), rnd() < 0.7]);
    const sh = ['#2f6f73', '#23304f', '#a8432f', '#4a7a4d'][rnd() * 4 | 0], ww = 24, hh = 40;
    const map = canvas(W_, H_, g => {
      g.fillStyle = col; g.fillRect(0, 0, W_, H_); for (let i = 0; i < 60; i++) { g.fillStyle = `rgba(90,50,30,${rnd() * 0.07})`; g.fillRect(rnd() * W_, rnd() * H_, 10 + rnd() * 40, 3 + rnd() * 12); } g.fillStyle = 'rgba(255,250,235,.75)'; g.fillRect(0, 0, W_, 7);
      for (const [x, y] of win) { g.fillStyle = '#fff4dc'; g.fillRect(x - ww / 2 - 4, y - hh / 2 - 4, ww + 8, hh + 8); g.fillStyle = '#41607c'; g.fillRect(x - ww / 2, y - hh / 2, ww, hh); g.fillStyle = 'rgba(200,232,245,.55)'; g.beginPath(); g.moveTo(x - ww / 2, y + hh / 2); g.lineTo(x + ww / 2, y - hh / 2); g.lineTo(x - ww / 2, y - hh / 2); g.fill(); g.fillStyle = '#fff4dc'; g.fillRect(x - 1.5, y - hh / 2, 3, hh); g.fillRect(x - ww / 2, y - 3, ww, 3); g.fillStyle = sh; g.fillRect(x - ww / 2 - 17, y - hh / 2 - 3, 13, hh + 6); g.fillRect(x + ww / 2 + 4, y - hh / 2 - 3, 13, hh + 6); g.fillStyle = 'rgba(0,0,0,.18)'; for (let k = 0; k < 6; k++) { g.fillRect(x - ww / 2 - 16, y - hh / 2 + k * 7, 11, 2); g.fillRect(x + ww / 2 + 5, y - hh / 2 + k * 7, 11, 2); } }
      if (shop) { const y = H_ - H_ / rows + 10; g.fillStyle = '#5a3a2a'; g.fillRect(16, y, W_ - 32, H_ - y); g.fillStyle = '#e9b767'; g.fillRect(28, y + 12, W_ * 0.5, H_ - y - 26); g.fillStyle = '#2f6f73'; g.fillRect(W_ * 0.68, y + 10, 46, H_ - y - 10); }
    });
    const em = canvas(W_, H_, g => { g.fillStyle = '#000'; g.fillRect(0, 0, W_, H_); g.fillStyle = '#ffc870'; for (const [x, y, on] of win) if (on) g.fillRect(x - ww / 2, y - hh / 2, ww, hh); if (shop) g.fillRect(28, H_ - H_ / rows + 22, W_ * 0.5, H_ / rows - 36); });
    const m = toon(0xffffff, { map, emissiveMap: em, emissive: 0xffffff, emissiveIntensity: 0 }); this.glow.push(m); return m;
  }
  house(x, z, w, h, d, col, shop, ry = 0) {
    const g = new THREE.Group(); g.position.set(x, 0, z); g.rotation.y = ry; this.scene.add(g); const side = toon(col), f = this.facade(w, h, '#' + new THREE.Color(col).getHexString(), shop); add(g, box(w, h, d), [side, side, side, side, f, side], 0, h / 2, 0);
    const s = new THREE.Shape([new THREE.Vector2(-d / 2 - 0.5, 0), new THREE.Vector2(d / 2 + 0.5, 0), new THREE.Vector2(0, 1.9)]), roof = add(g, new THREE.ExtrudeGeometry(s, { depth: w + 0.5, bevelEnabled: false }), toon([0xc95a3a, 0xb84c3a, 0x46618a][rnd() * 3 | 0]), -w / 2 - 0.25, h, 0); roof.rotation.y = Math.PI / 2;
    add(g, box(0.7, 1.6, 0.7), toon(0xa8573f), w * 0.25, h + 1.5, -0.6);
    if (shop) { const st = canvas(256, 32, c => { for (let i = 0; i < 16; i++) { c.fillStyle = i % 2 ? '#fff4dc' : shop; c.fillRect(i * 16, 0, 16, 32); } }), a = add(g, box(w * 0.92, 0.08, 1.7), toon(0xffffff, { map: st }), 0, 2.75, d / 2 + 0.8); a.rotation.x = 0.35; }
  }
  town() {
    const C = [0xf4c56a, 0xef8f6b, 0xf6e3bd, 0x8fc4c0, 0xe9a4a0, 0xf2b04f, 0xcfe0c0], z = -20.8; let i = 0;
    for (const [x, w, h, s] of [[-33, 8, 8.2], [-25.6, 6.4, 10.4, '#2f66f0'], [-19.6, 5.4, 7.9], [-14, 5.6, 9.4, '#ff5a3c'], [14.2, 6, 8.2, '#2a9d97'], [20.2, 5.8, 10.6], [26.4, 6.4, 8.4, '#ffb81f'], [33.6, 8, 9.8]]) this.house(x, z - (i % 2) * 0.5, w, h, 5, C[i++ % 7], s);
    for (const s of [-1, 1]) for (let k = 0; k < 3; k++) this.house(s * 36, -11 + k * 9.5, 8.6, 7 + rnd() * 3, 5, C[(i++) % 7], k === 1 ? '#ff5a3c' : null, -s * Math.PI / 2);
    const lh = new THREE.Group(); lh.position.set(4.5, -1, -62); this.scene.add(lh); const wht = toon(0xfff4dc), red = toon(0xff5a3c); add(lh, new THREE.CylinderGeometry(7, 9, 3, 9), toon(0x8c7b6a), 0, 0.5, 0, false);
    for (let k = 0; k < 5; k++) add(lh, new THREE.CylinderGeometry(1.75 - k * 0.17, 1.92 - k * 0.17, 2.7, 18), k % 2 ? red : wht, 0, 3.2 + k * 2.7, 0, false); add(lh, new THREE.CylinderGeometry(1.3, 1.3, 0.3, 16), toon(0x23304f), 0, 15.5, 0, false); add(lh, new THREE.CylinderGeometry(0.75, 0.75, 1.5, 12), this.lampMat, 0, 16.4, 0, false); add(lh, new THREE.ConeGeometry(1.2, 1.2, 16), red, 0, 17.8, 0, false);
    this.beam = new THREE.Mesh(new THREE.ConeGeometry(4, 46, 20, 1, true).translate(0, -23, 0).rotateZ(Math.PI / 2), new THREE.MeshBasicMaterial({ color: 0xffe9a8, transparent: true, opacity: 0, depthWrite: false, side: THREE.DoubleSide, blending: THREE.AdditiveBlending })); this.beam.position.set(0, 16.4, 0); lh.add(this.beam);
    const hill = this.hillMat = toon(0x6c9a7a); for (const [x, s, h] of [[-95, 46, 17], [-52, 30, 10], [70, 40, 15], [115, 50, 21], [-140, 60, 26]]) { const o = add(this.scene, new THREE.SphereGeometry(1, 24, 12, 0, 7, 0, 1.6), hill, x, -2, -135, false, false); o.scale.set(s, h, 14); }
  }
  sea() {
    this.seaU = { t: { value: 0 }, a: { value: new THREE.Color() }, b: { value: new THREE.Color() }, g: { value: new THREE.Color() } };
    const o = new THREE.Mesh(new THREE.PlaneGeometry(460, 170), new THREE.ShaderMaterial({ uniforms: this.seaU, vertexShader: 'varying vec3 w;void main(){w=(modelMatrix*vec4(position,1.)).xyz;gl_Position=projectionMatrix*viewMatrix*vec4(w,1.);}', fragmentShader: `varying vec3 w;uniform float t;uniform vec3 a,b,g;void main(){float d=clamp((-w.z-24.)/110.,0.,1.);float s=sin(w.x*.55+t*.8+sin(w.z*.7+t)*1.6)*sin(w.z*(1.7-d)+t*1.3+sin(w.x*.21)*2.);float l=smoothstep(.62,.7,s)*(1.-d*.65);vec3 c=mix(a,b,d);gl_FragColor=vec4(mix(c,g,l*.6),1.);
      #include <colorspace_fragment>
      }` })); o.rotation.x = -Math.PI / 2; o.position.set(0, -1.9, -109); this.scene.add(o);
    for (const [x, z, s, c] of [[-7, -33, 1, 0xff5a3c], [9, -40, 1.1, 0x2f66f0], [-2, -52, 0.9, 0xffc22e], [-22, -58, 1.2, 0xfff4dc]]) { const g = new THREE.Group(); g.position.set(x, -1.7, z); g.scale.setScalar(s); this.scene.add(g); const h = add(g, new THREE.CapsuleGeometry(0.9, 3.4, 4, 10).rotateZ(Math.PI / 2), toon(c), 0, 0.4, 0, false); h.scale.y = 0.75; add(g, box(3.6, 0.12, 1.3), toon(0xe6c08a), 0, 1.02, 0, false); add(g, new THREE.CylinderGeometry(0.06, 0.08, 5.4, 6), toon(0x7a5236), 0.2, 3.5, 0, false); const sl = new THREE.Mesh(new THREE.ShapeGeometry(new THREE.Shape([new THREE.Vector2(0, 0), new THREE.Vector2(-2.3, 0.1), new THREE.Vector2(0, 4.4)])), new THREE.MeshToonMaterial({ color: 0xfff8e8, side: THREE.DoubleSide })); sl.position.set(0.1, 1.6, 0); g.add(sl); this.boats.push(g); }
  }
  crowd() {
    const n = 64, b = new THREE.InstancedMesh(new THREE.CapsuleGeometry(0.24, 0.62, 4, 8), toon(0xffffff), n), h = new THREE.InstancedMesh(new THREE.SphereGeometry(0.19, 10, 8), toon(0xffffff), n), k = new THREE.InstancedMesh(new THREE.SphereGeometry(0.205, 10, 6, 0, 7, 0, 1.5), toon(0xffffff), n), c = new THREE.Color();
    this.fans = []; for (let i = 0; i < n; i++) { this.fans.push([-19 + (i % 32) * 1.22 + rnd() * 0.5, i < 32 ? -W - 1.15 : -W - 1.75, rnd() * 6, 0.9 + rnd() * 0.25]); b.setColorAt(i, c.set([0x2f66f0, 0xffc22e, 0xff5a3c, 0xfff4dc, 0x2a9d97, 0xe58ba0][rnd() * 6 | 0])); h.setColorAt(i, c.set([0xf2c29b, 0xc98a5b, 0x8a5533, 0xe3a878][rnd() * 4 | 0])); k.setColorAt(i, c.set([0x2b1d1a, 0x6b3a1e, 0xd8622b, 0xe8bd5a][rnd() * 4 | 0])); }
    this.fanM = [b, h, k]; b.castShadow = true; this.fanM.forEach(m => { m.frustumCulled = false; this.scene.add(m); }); this.hype = 0;
  }
  goals() {
    const m = toon(0xffffff), r = 0.075; this.nets = [];
    for (const s of [-1, 1]) {
      const g = new THREE.Group(); g.position.x = s * L; this.scene.add(g); for (const z of [-1, 1]) { add(g, new THREE.CylinderGeometry(r, r, GH, 10), m, 0, GH / 2, z * GW); add(g, new THREE.CylinderGeometry(0.04, 0.04, 1.6, 6).rotateZ(Math.PI / 2), m, s * 0.8, 0.04, z * GW); } const bar = add(g, new THREE.CylinderGeometry(r, r, GW * 2, 10), m, 0, GH, 0); bar.rotation.x = Math.PI / 2;
      const p = [], q = (a, b) => p.push(...a, ...b), D = 1.6, T = 0.75, st = 0.26, back = y => s * (T + (D - T) * (1 - y / GH));
      for (let z = -GW; z <= GW + 0.01; z += st) { q([s * T, GH, z], [s * D, 0, z]); q([0, GH, z], [s * T, GH, z]); } for (let y = 0; y <= GH; y += st) { q([back(y), y, -GW], [back(y), y, GW]); for (const z of [-GW, GW]) q([0, y, z], [back(y), y, z]); } for (let x = 0; x < D; x += st) for (const z of [-GW, GW]) q([s * x, 0, z], [s * x, x < T ? GH : GH * (1 - (x - T) / (D - T)), z]); for (let x = 0; x < T; x += st) q([s * x, GH, -GW], [s * x, GH, GW]);
      const ln = new THREE.LineSegments(new THREE.BufferGeometry().setAttribute('position', new THREE.Float32BufferAttribute(p, 3)), new THREE.LineBasicMaterial({ color: 0xffffff, transparent: true, opacity: 0.6 })); g.add(ln); this.nets.push(ln);
    }
  }
  setNight(on, now) { this.target = on ? 1 : 0; if (now) { this.night = this.target; this.applyLight(); } }
  applyLight() {
    const n = this.night, mix = (o, a, b) => o.set(a).lerp(new THREE.Color(b), n); mix(this.skyU.a.value, 0xffe2b0, 0x4a4f8c); mix(this.skyU.b.value, 0x9fd8e6, 0x2a2f68); mix(this.skyU.c.value, 0x3f9fd8, 0x10143a); this.skyU.n.value = n;
    mix(this.sun.color, 0xffe3b5, 0x9fb4ff); this.sun.intensity = 2.55 - 1.3 * n; mix(this.hemi.color, 0xdff1ff, 0x7078c8); mix(this.hemi.groundColor, 0xd99a6c, 0x4a3a60); this.hemi.intensity = 1.6 - 0.65 * n; mix(this.cloudMat.color, 0xffffff, 0x5a60a8); mix(this.hillMat.color, 0x7fb08a, 0x2c3a66); mix(this.lampMat.color, 0xfff6dc, 0xffdf94);
    mix(this.seaU.a.value, 0x2fa7b5, 0x23356e); mix(this.seaU.b.value, 0x7fd0d6, 0x4a4f8c); mix(this.seaU.g.value, 0xffffff, 0xffd58a); for (const m of this.glow) m.emissiveIntensity = n * 1.1; for (const l of this.lamps) l.intensity = n * 13; this.beam.material.opacity = n * 0.16; this.scene.fog.color.copy(this.skyU.a.value);
  }
  update(dt, t) {
    if (Math.abs(this.night - this.target) > 0.002) { this.night += (this.target - this.night) * Math.min(1, dt * 3); this.applyLight(); }
    this.seaU.t.value = t; this.beam.rotation.y = t * 0.5; this.clouds.position.x = Math.sin(t * 0.01) * 20; this.boats.forEach((b, i) => { b.position.y = -1.7 + Math.sin(t * 0.9 + i * 2) * 0.12; b.rotation.z = Math.sin(t * 0.7 + i) * 0.04; }); this.flags.forEach((f, i) => { f.rotation.x = Math.sin(t * 3 + i) * 0.35; });
    this.hype = Math.max(0, this.hype - dt * 0.35); const m = new THREE.Matrix4(), q = new THREE.Quaternion(), v = new THREE.Vector3(), s = new THREE.Vector3(); this.fans.forEach(([x, z, p, h], i) => { const y = Math.max(0, Math.sin(t * (3 + this.hype * 6) + p)) * (0.04 + this.hype * 0.45); s.setScalar(h); this.fanM.forEach((o, k) => { m.compose(v.set(x, y + [0.62, 1.32, 1.36][k] * h, z), q, s); o.setMatrixAt(i, m); }); }); this.fanM.forEach(o => (o.instanceMatrix.needsUpdate = true));
  }
}
