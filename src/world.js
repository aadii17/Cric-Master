import * as THREE from 'three'; import { L, W, GW, GH } from './sim.js'; import { toon, fanGeometry, fanMat } from './avatar.js'; import { canopy, crown, trunk, grass, leafMat, wind } from './foliage.js';
let seed = 7; const rnd = () => { seed = (seed * 16807) % 2147483647; return seed / 2147483647; };
const canvas = (w, h, draw, rep) => { const c = document.createElement('canvas'); c.width = w; c.height = h; draw(c.getContext('2d'), w, h); const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 8; if (rep) { t.wrapS = t.wrapT = THREE.RepeatWrapping; t.repeat.set(...rep); } return t; };
const add = (p, g, m, x = 0, y = 0, z = 0, cast = true, recv = true) => { const o = new THREE.Mesh(g, m); o.position.set(x, y, z); o.castShadow = cast; o.receiveShadow = recv; p.add(o); return o; };
const box = (w, h, d) => new THREE.BoxGeometry(w, h, d);

export class World {
  constructor(scene) {
    this.scene = scene; this.night = 0; this.glow = []; this.spin = []; this.boats = []; this.flags = [];
    this.sun = new THREE.DirectionalLight(0xffffff, 3); const s = this.sun; s.position.set(-25, 24, 16); s.castShadow = true; s.shadow.mapSize.set(2048, 2048); Object.assign(s.shadow.camera, { left: -33, right: 33, top: 27, bottom: -24, near: 1, far: 80 }); s.shadow.bias = -0.0006; s.shadow.normalBias = 0.03; scene.add(s, s.target);
    this.hemi = new THREE.HemisphereLight(0xffffff, 0x886655, 1.5); scene.add(this.hemi);
    this.sky(); this.court(); this.trees(); this.quay(); this.town(); this.sea(); this.crowd(); this.goals(); this.setNight(false, true);
  }
  sky() {
    this.skyU = { a: { value: new THREE.Color() }, b: { value: new THREE.Color() }, c: { value: new THREE.Color() }, hi: { value: new THREE.Color() }, lo: { value: new THREE.Color() }, n: { value: 0 }, t: { value: 0 } };
    // The clouds are costly, so they are painted once into a panorama and reused.
    const m = new THREE.ShaderMaterial({ depthTest: false, depthWrite: false, uniforms: this.skyU, vertexShader: 'varying vec2 u;void main(){u=uv;gl_Position=vec4(position.xy,0.,1.);}', fragmentShader: `varying vec2 u;uniform vec3 a,b,c,hi,lo;uniform float n,t;float h(vec2 p){return fract(sin(dot(p,vec2(41.3,289.1)))*43758.5);}
      float vn(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h(i),h(i+vec2(1.,0.)),f.x),mix(h(i+vec2(0.,1.)),h(i+1.),f.x),f.y);}
      float puff(vec2 p){float s=0.,k=.5;for(int i=0;i<6;i++){float q=vn(p);s+=k*(1.-abs(q*2.-1.)*.75);p=p*2.07+vec2(3.1,1.7);k*=.5;}return s;}
      float den(vec2 p,float y){float m=vn(p*.42+7.)*.75+vn(p*.9+2.)*.35;return puff(p)*.62+m*.72-.83-smoothstep(.1,.62,y)*.32+smoothstep(.2,.02,y)*.06;}
      void main(){float az=(u.x-.5)*6.28318,el=u.y*1.3-.05;vec3 v=vec3(sin(az)*cos(el),sin(el),-cos(az)*cos(el));float y=max(v.y,0.);vec3 k=mix(a,b,smoothstep(0.,.16,y));k=mix(k,c,smoothstep(.1,.55,y));
      vec2 p=vec2(atan(v.x,-v.z)*4.1+t*.004+1.3,y*8.2);float e=den(p,y),f=den(p+vec2(-.2,.24),y);float cov=smoothstep(0.,.075,e);float lit=clamp(.52+(e-f)*3.6,0.,1.);lit=floor(lit*5.+vn(p*9.)*.9)/5.;vec3 cl=mix(lo,hi,clamp(lit,0.,1.));k=mix(k,cl,cov*(1.-smoothstep(.55,.8,y)*.5)*smoothstep(-.01,.03,v.y));
      vec2 s2=vec2(atan(v.x,-v.z),v.y)*70.;float s=step(.985,h(floor(s2)))*smoothstep(.16,.05,length(fract(s2)-.5))*n*(1.-cov);gl_FragColor=vec4(k+s,1.);}` });
    this.pano = new THREE.WebGLRenderTarget(4096, 1024, { type: THREE.HalfFloatType, depthBuffer: false, wrapS: THREE.RepeatWrapping }); this.skyScene = new THREE.Scene(); const quad = new THREE.Mesh(new THREE.PlaneGeometry(2, 2), m); quad.frustumCulled = false; this.skyScene.add(quad); this.skyCam = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1); this.skyDirty = true;
    const dome = new THREE.ShaderMaterial({ side: THREE.BackSide, depthWrite: false, fog: false, uniforms: { p: { value: this.pano.texture } }, vertexShader: 'varying vec3 d;void main(){d=position;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}', fragmentShader: `varying vec3 d;uniform sampler2D p;void main(){vec3 v=normalize(d);gl_FragColor=vec4(textureLod(p,vec2(atan(v.x,-v.z)/6.28318+.5,clamp((asin(v.y)+.05)/1.3,0.,1.)),0.).rgb,1.);
      #include <colorspace_fragment>
      }` });
    const o = this.dome = new THREE.Mesh(new THREE.SphereGeometry(230, 48, 24), dome); o.frustumCulled = false; this.scene.add(o);
  }

  court() {
    const X0 = -29, Z0 = -13, AW = 58, AH = 36, PX = 38, w = AW * PX, h = AH * PX, G = c => c[rnd() * c.length | 0];
    const t = canvas(w, h, g => {
      g.fillStyle = '#6f9a35'; g.fillRect(0, 0, w, h);
      const blot = (x, y, r, col) => { const q = g.createRadialGradient(x, y, 0, x, y, r); q.addColorStop(0, col); q.addColorStop(1, col.replace(/[\d.]+\)$/, '0)')); g.fillStyle = q; g.fillRect(x - r, y - r, r * 2, r * 2); };
      for (let i = 0; i < 240; i++) blot(rnd() * w, rnd() * h, 60 + rnd() * 190, G(['rgba(150,178,62,.34)', 'rgba(64,122,48,.38)', 'rgba(178,190,80,.26)', 'rgba(48,108,58,.32)', 'rgba(120,160,50,.35)']));
      const at = (x, z) => [(x - X0) * PX, (z - Z0) * PX]; for (const [x, z, r, n] of [[-L + 1, 0, 2.4, 9], [L - 1, 0, 2.4, 9], [0, 0, 2, 4], [-9, 4, 2.4, 3], [11, -5, 2, 3], [4, 8, 2, 2]]) for (let i = 0; i < n; i++) { const [px, py] = at(x + (rnd() - 0.5) * r, z + (rnd() - 0.5) * r * 2); blot(px, py, 26 + rnd() * 44, 'rgba(176,140,84,.42)'); }
      for (let i = 0; i < 52000; i++) { const x = rnd() * w, y = rnd() * h; g.strokeStyle = G(['rgba(168,196,74,.34)', 'rgba(52,104,42,.36)', 'rgba(204,212,110,.24)', 'rgba(92,142,46,.4)', 'rgba(40,92,52,.26)']); g.lineWidth = 1.5 + rnd() * 2.5; g.beginPath(); g.moveTo(x, y); g.lineTo(x + (rnd() - 0.5) * 7, y - 4 - rnd() * 9); g.stroke(); }
      g.translate(-X0 * PX, -Z0 * PX); g.scale(PX, PX); g.lineCap = 'round';
      const line = f => { for (let i = 0; i < 3; i++) { g.strokeStyle = 'rgba(250,248,228,' + (0.5 + i * 0.12) + ')'; g.lineWidth = 0.17 - i * 0.035; g.setLineDash([1.2 + rnd(), 0.03 + rnd() * 0.07, 0.5 + rnd(), 0.02]); g.beginPath(); f(); g.stroke(); } };
      line(() => g.rect(-L + 0.08, -W + 0.08, 2 * L - 0.16, 2 * W - 0.16)); line(() => { g.moveTo(0, -W); g.lineTo(0, W); }); line(() => g.arc(0, 0, 4, 0, 7)); for (const s of [-1, 1]) line(() => { g.moveTo(s * L, -5.6); g.lineTo(s * (L - 5), -5.6); g.lineTo(s * (L - 5), 5.6); g.lineTo(s * L, 5.6); }); g.setLineDash([]); g.fillStyle = '#f7f4dc'; for (const s of [-1, 0, 1]) { g.beginPath(); g.arc(s * (L - 3.6), 0, 0.15, 0, 7); g.fill(); }
    });
    const m = add(this.scene, new THREE.PlaneGeometry(AW, AH), new THREE.MeshLambertMaterial({ map: t, color: new THREE.Color(1.42, 1.3, 1) }), X0 + AW / 2, 0, Z0 + AH / 2, false); m.rotation.x = -Math.PI / 2; this.blades = grass(t, [X0, Z0, AW, AH], 25000, (x, z) => Math.abs(x) < L && Math.abs(z) < W); this.scene.add(this.blades);
    // low dry-stone wall around the green
    const stone = canvas(512, 128, (g, w, h) => { g.fillStyle = '#7d705f'; g.fillRect(0, 0, w, h); for (let r = 0; r < 4; r++) for (let x = -20 + (r % 2) * 22; x < w;) { const b = 26 + rnd() * 38, k = 150 + rnd() * 62; g.fillStyle = `rgb(${k + 16},${k + 2},${k - 24})`; g.beginPath(); g.roundRect(x + 2, r * 32 + 2, b - 3, 28, 8); g.fill(); g.fillStyle = 'rgba(255,244,214,.28)'; g.fillRect(x + 6, r * 32 + 4, b - 14, 6); if (rnd() < 0.3) { g.fillStyle = 'rgba(96,128,52,.5)'; g.beginPath(); g.ellipse(x + b / 2, r * 32 + 27, b / 3, 7, 0, 0, 7); g.fill(); } x += b; } }, [1, 1]);
    const wall = (x, z, len, rot) => { const tx = stone.clone(); tx.repeat.set(len / 3.4, 1); tx.needsUpdate = true; const o = add(this.scene, box(len, 0.72, 0.42), new THREE.MeshLambertMaterial({ map: tx }), x, 0.34, z); o.rotation.y = rot; const c = add(this.scene, box(len + 0.04, 0.11, 0.54), new THREE.MeshLambertMaterial({ color: 0xd8c7a0 }), x, 0.74, z); c.rotation.y = rot; };
    wall(0, -W - 0.4, L * 2 + 1.2, 0); for (const s of [-1, 1]) for (const e of [-1, 1]) wall(s * (L + 0.4), e * (GW + 0.35 + (W - GW) / 2), W - GW, Math.PI / 2);
  }
  trees() {
    const lm = this.leaf = leafMat(), bark = new THREE.MeshLambertMaterial({ color: 0x7b5a41 }), put = (g, x, y, z, s = 1, ry = 0) => { const o = add(this.scene, g, lm, x, y, z); o.scale.setScalar(s); o.rotation.y = ry; return o; };
    const kinds = [canopy(crown(2.3, 3.1, 5.2, 15), 62, 0.36, 0x2f6a34, 0xb9cf4e), canopy(crown(2, 2.8, 4.9, 13), 62, 0.34, 0x3a7a3a, 0xd3d95c), canopy(crown(2.7, 2.7, 4.8, 16), 60, 0.36, 0x2b6240, 0x9cc552)], trunks = [trunk(4.4, 0.22, bark), trunk(4.1, 0.19, bark), trunk(4, 0.24, bark)];
    [[-23.6, -16.2, 1.3, 0], [-15.2, -16.6, 0.98, 1], [-8.8, -17.2, 0.8, 2], [9.4, -17.2, 0.82, 1], [15.8, -16.4, 1.02, 2], [23.8, -16, 1.32, 0], [-26.4, -6, 1.15, 2], [-26.8, 7.5, 1.3, 0], [26.6, -5, 1.18, 1], [27, 8, 1.3, 2]].forEach(([x, z, s, k], i) => { put(kinds[k], x, 0, z, s, i * 1.9); const t = trunks[k].clone(); t.position.set(x, 0, z); t.scale.setScalar(s); t.rotation.y = i * 1.9; this.scene.add(t); });
    // unseen branches overhead throw dappled shade across the green
    const gob = new THREE.MeshBasicMaterial({ map: lm.map, alphaTest: 0.5, side: THREE.DoubleSide, colorWrite: false, depthWrite: false }); const veil = [0, 1].map(() => canopy(crown(3.4, 3, 0, 17), 17, 0.42, 0, 0)); [[-17, 9, 1.5], [-6.5, 11.5, 1.25], [5, 10.5, 1.4], [17.5, 9, 1.5], [-15, -5.5, 1.15], [10, -7, 1.3], [-2, -9.5, 0.9], [20, -1, 1.1], [-25, 3, 1.2]].forEach(([x, z, s], i) => { const o = add(this.scene, veil[i % 2], gob, x - 12.5, 12, z + 8, true, false); o.scale.set(s * 1.25, s * 0.7, s); o.rotation.y = i * 1.3; });
    const F = [0xff6f61, 0xffd23f, 0xfff6e0, 0xf58ab4, 0xb58be8], bush = (x, z, s, len = 1) => { const b = []; for (let i = 0; i < 4 * len; i++) b.push([(i - 2 * len) * 0.55 + rnd() * 0.3, 0.35 + rnd() * 0.25, (rnd() - 0.5) * 0.5, 0.42 + rnd() * 0.2]); return put(canopy(b, 70, 0.15, 0x2f6a34, 0x9fc24a, [F, 0.16]), x, 0, z, s); };
    for (let i = 0; i < 9; i++) bush(-18 + i * 4.5, -W - 1.05, 0.72 + rnd() * 0.3, 1 + (i % 2)); for (const s of [-1, 1]) for (const z of [-11, -6.4, 6.4, 11]) bush(s * (L + 1.3), z, 1).rotation.y = Math.PI / 2; for (const x of [-27, -24, 24, 27]) bush(x, 13 + rnd() * 4, 1.2, 2);
    const fl = new THREE.InstancedMesh(new THREE.CircleGeometry(0.055, 6).rotateX(-0.9), new THREE.MeshLambertMaterial({ side: THREE.DoubleSide }), 700), M = new THREE.Matrix4(), c = new THREE.Color(); for (let i = 0; i < 700; i++) { const e = rnd() < 0.7; let x = -28 + rnd() * 56, z = e ? 12.6 + rnd() * 9 : -12.4 + rnd() * 25; if (!e && rnd() < 0.8) x = Math.sign(x) * (20.8 + rnd() * 7); fl.setMatrixAt(i, M.makeTranslation(x, 0.17 + rnd() * 0.12, z)); fl.setColorAt(i, c.set(F[(i * 7) % 5 === 4 ? 4 : i % 3])); } fl.receiveShadow = true; this.scene.add(fl);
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
    const cream = toon(0xfff1d2), wood = toon(0xa06a42); for (const [x, z, c] of [[-21.4, -15.4, 0xe4573d], [-12.2, -15.6, 0xf2ead2], [12.4, -15.6, 0x2f7f86], [21, -15.4, 0xe4573d], [18.2, -15.9, 0xf2ead2]]) { add(this.scene, new THREE.CylinderGeometry(0.05, 0.05, 2.7, 8), cream, x, 1.35, z); const p = add(this.scene, new THREE.ConeGeometry(1.35, 0.6, 8), toon(c), x, 2.75, z); p.rotation.y = 0.3; add(this.scene, new THREE.CylinderGeometry(0.5, 0.5, 0.06, 14), wood, x, 0.85, z); for (const s of [-1, 1]) { add(this.scene, box(0.4, 0.06, 0.4), wood, x + s * 0.95, 0.5, z); add(this.scene, box(0.06, 0.95, 0.4), wood, x + s * 1.13, 0.5, z); } }
  }
  facade(w, h, col, shop) {
    const S = 512, H = Math.round(S * h / w), win = [], cols = Math.max(2, Math.round(w / 2)), rows = Math.max(2, Math.floor(h / 2.8)), rh = H / rows, sh = ['#2f6b5e', '#335a7a', '#8f4030', '#4d7040'][rnd() * 4 | 0], ww = 46, hh = 78;
    for (let r = shop ? 1 : 0; r < rows; r++) for (let c = 0; c < cols; c++) win.push([(c + 0.5) / cols * S, H - (r + 0.52) * rh, rnd() < 0.7, rnd() < 0.55]);
    const map = canvas(S, H, g => {
      g.fillStyle = col; g.fillRect(0, 0, S, H); for (let i = 0; i < 900; i++) { g.fillStyle = ['rgba(255,240,200,.08)', 'rgba(130,70,40,.06)', 'rgba(90,70,110,.05)'][i % 3]; g.save(); g.translate(rnd() * S, rnd() * H); g.rotate(rnd() - 0.5); g.fillRect(0, 0, 20 + rnd() * 80, 5 + rnd() * 18); g.restore(); }
      for (let i = 0; i < 9; i++) { const x = rnd() * S, y = rnd() * H; g.fillStyle = 'rgba(196,120,84,.35)'; for (let k = 0; k < 9; k++) g.fillRect(x + (k % 3) * 15 + ((k / 3 | 0) % 2) * 6, y + (k / 3 | 0) * 8, 13, 6); }
      let q = g.createLinearGradient(0, 0, 0, H); q.addColorStop(0, 'rgba(70,40,70,.34)'); q.addColorStop(0.1, 'rgba(70,40,70,0)'); q.addColorStop(0.8, 'rgba(110,70,50,0)'); q.addColorStop(1, 'rgba(90,60,50,.4)'); g.fillStyle = q; g.fillRect(0, 0, S, H); g.fillStyle = 'rgba(255,246,220,.6)'; g.fillRect(0, H - rh - 5, S, 7);
      for (const [x, y, , box] of win) {
        g.fillStyle = 'rgba(70,35,50,.28)'; g.fillRect(x - ww / 2 - 30, y - hh / 2 + 4, ww + 74, hh + 12); g.fillStyle = '#f2e6c8'; g.fillRect(x - ww / 2 - 6, y - hh / 2 - 8, ww + 12, hh + 14); q = g.createLinearGradient(x, y - hh / 2, x, y + hh / 2); q.addColorStop(0, '#2c4058'); q.addColorStop(1, '#6f97a8'); g.fillStyle = q; g.fillRect(x - ww / 2, y - hh / 2, ww, hh);
        g.fillStyle = 'rgba(255,240,205,.4)'; g.beginPath(); g.moveTo(x - ww / 2, y + 10); g.lineTo(x + ww / 2, y - 30); g.lineTo(x + ww / 2, y - 12); g.lineTo(x - ww / 2, y + 28); g.fill(); g.fillStyle = '#f2e6c8'; g.fillRect(x - 2, y - hh / 2, 4, hh); g.fillRect(x - ww / 2, y - 14, ww, 4);
        for (const s of [-1, 1]) { const sx = x + s * (ww / 2 + 19) - 12; g.fillStyle = sh; g.fillRect(sx, y - hh / 2 - 5, 24, hh + 9); for (let k = 0; k < 11; k++) { g.fillStyle = k % 2 ? 'rgba(255,255,230,.17)' : 'rgba(10,20,40,.22)'; g.fillRect(sx + 3, y - hh / 2 + k * 7.2, 18, 3); } }
        if (box) { g.fillStyle = '#8a4a30'; g.fillRect(x - ww / 2 - 6, y + hh / 2 + 4, ww + 12, 11); for (let k = 0; k < 34; k++) { g.fillStyle = k < 18 ? ['#3f7a3a', '#5f9a40'][k % 2] : ['#ff5f52', '#ff9ab8', '#ffd84d', '#fff'][k % 4]; g.beginPath(); g.arc(x - ww / 2 - 6 + rnd() * (ww + 12), y + hh / 2 + 3 - rnd() * 12, 3.5 + rnd() * 3, 0, 7); g.fill(); } }
      }
      if (shop) { const y = H - rh + 16; g.fillStyle = '#5b3829'; g.fillRect(24, y, S - 48, H - y); q = g.createLinearGradient(0, y, 0, H); q.addColorStop(0, '#f7c878'); q.addColorStop(1, '#8a5232'); g.fillStyle = q; g.fillRect(42, y + 18, S * 0.55, H - y - 44); for (let k = 0; k < 40; k++) { g.fillStyle = ['#c4482f', '#3d6b4d', '#f4e2b0', '#7a3b27', '#e79a3c'][k % 5]; g.fillRect(50 + (k % 20) * 13.4, y + 40 + (k / 20 | 0) * 40 + rnd() * 6, 9, 18 + rnd() * 9); } g.strokeStyle = '#5b3829'; g.lineWidth = 7; for (const f of [0.33, 0.66]) { g.beginPath(); g.moveTo(42 + S * 0.55 * f, y); g.lineTo(42 + S * 0.55 * f, H); g.stroke(); } g.fillStyle = '#2f5f5a'; g.fillRect(S * 0.72, y + 12, 96, H - y); g.fillStyle = '#f2cf8a'; g.fillRect(S * 0.72 + 16, y + 26, 64, 66); }
      else { g.fillStyle = '#6b3f2b'; g.beginPath(); g.roundRect(S / cols - 34, H - 118, 68, 130, [34, 34, 0, 0]); g.fill(); g.strokeStyle = '#ead9b4'; g.lineWidth = 8; g.stroke(); }
    });
    const em = canvas(S, H, g => { g.fillStyle = '#000'; g.fillRect(0, 0, S, H); for (const [x, y, on] of win) if (on) { g.fillStyle = '#ffbe66'; g.fillRect(x - ww / 2, y - hh / 2, ww, hh); g.fillStyle = '#7a4a20'; g.fillRect(x - 2, y - hh / 2, 4, hh); } g.fillStyle = '#ffb255'; if (shop) g.fillRect(42, H - rh + 34, S * 0.55, rh - 60); });
    const m = new THREE.MeshLambertMaterial({ map, emissiveMap: em, emissive: 0xffffff, emissiveIntensity: 0 }); this.glow.push(m); return m;
  }

  house(x, z, w, h, d, col, shop, ry = 0) {
    const g = new THREE.Group(); g.position.set(x, 0, z); g.rotation.y = ry; this.scene.add(g); const side = new THREE.MeshLambertMaterial({ color: col }), f = this.facade(w, h, '#' + new THREE.Color(col).getHexString(), shop); add(g, box(w, h, d), [side, side, side, side, f, side], 0, h / 2, 0);
    const s = new THREE.Shape([new THREE.Vector2(-d / 2 - 0.5, 0), new THREE.Vector2(d / 2 + 0.5, 0), new THREE.Vector2(0, 1.9)]), roof = add(g, new THREE.ExtrudeGeometry(s, { depth: w + 0.5, bevelEnabled: false }), (this.tile ||= new THREE.MeshLambertMaterial({ map: canvas(256, 256, g => { g.fillStyle = '#9c4229'; g.fillRect(0, 0, 256, 256); for (let y = 0; y < 8; y++) for (let x = 0; x < 12; x++) { g.fillStyle = ['#d9693d', '#c9572f', '#e4824c', '#b64c30', '#dd7443'][rnd() * 5 | 0]; g.beginPath(); g.roundRect(x * 21.3 + 1, y * 32 + 1, 19, 34, [0, 0, 9, 9]); g.fill(); g.fillStyle = 'rgba(255,220,160,.28)'; g.fillRect(x * 21.3 + 5, y * 32 + 3, 4, 22); } }, [0.45, 0.45]) })), -w / 2 - 0.25, h, 0); roof.rotation.y = Math.PI / 2;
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
    const cols = [0xc9543c, 0xf1e3c0, 0x3f8f86, 0xd99a2b, 0x5675b5, 0xc97a94, 0x7a9a4a], mk = i => ({ shirt: cols[i % 7], shorts: 0x4a4a5c, sock: 0xffffff, shoe: 0xffffff, trim: 0xf5ead0, num: '#fff' }); this.fans = []; this.fanM = [];
    for (let v = 0; v < 7; v++) { const m = new THREE.InstancedMesh(fanGeometry(v + 1, mk(v)), fanMat, 5); m.frustumCulled = false; m.receiveShadow = true; this.scene.add(m); this.fanM.push(m); for (let k = 0; k < 5; k++) { const n = v + k * 7; this.fans.push([-19.3 + n * 1.13 + (rnd() - 0.5) * 0.8, -W - 1.55 - rnd() * 1.1, rnd() * 6, 0.86 + rnd() * 0.2, v, k, (rnd() - 0.5) * 1.1]); } } this.hype = 0;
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
  paintSky(r) { if (!this.skyDirty) return; this.skyDirty = false; r.setRenderTarget(this.pano); r.render(this.skyScene, this.skyCam); r.setRenderTarget(null); }
  applyLight() { this.skyDirty = true;
    const n = this.night, mix = (o, a, b) => o.set(a).lerp(new THREE.Color(b), n); mix(this.skyU.a.value, 0xffe9c4, 0x55528f); mix(this.skyU.b.value, 0x86c5e8, 0x2b3170); mix(this.skyU.c.value, 0x1f6fc4, 0x0d1238); mix(this.skyU.hi.value, 0xfffaf0, 0x7c84c4); mix(this.skyU.lo.value, 0x9db4d2, 0x2a3066); this.skyU.n.value = n;
    mix(this.sun.color, 0xffdf9e, 0x8fa6ff); this.sun.intensity = 3.5 - 2.35 * n; mix(this.hemi.color, 0xa9c8ff, 0x6070c8); mix(this.hemi.groundColor, 0x8fa35c, 0x3a3560); this.hemi.intensity = 1.35 - 0.4 * n; mix(this.hillMat.color, 0x7fb08a, 0x2c3a66); mix(this.lampMat.color, 0xfff6dc, 0xffdf94);
    mix(this.seaU.a.value, 0x2fa7b5, 0x23356e); mix(this.seaU.b.value, 0x7fd0d6, 0x4a4f8c); mix(this.seaU.g.value, 0xffffff, 0xffd58a); for (const m of this.glow) m.emissiveIntensity = n * 1.1; for (const l of this.lamps) l.intensity = n * 13; this.beam.material.opacity = n * 0.16; this.scene.fog.color.copy(this.skyU.a.value);
  }
  update(dt, t) {
    if (Math.abs(this.night - this.target) > 0.002) { this.night += (this.target - this.night) * Math.min(1, dt * 3); this.applyLight(); }
    this.seaU.t.value = t; this.beam.rotation.y = t * 0.5; wind.value = t; this.sun.shadow.autoUpdate = false; if ((this.odd = !this.odd)) this.sun.shadow.needsUpdate = true; this.boats.forEach((b, i) => { b.position.y = -1.7 + Math.sin(t * 0.9 + i * 2) * 0.12; b.rotation.z = Math.sin(t * 0.7 + i) * 0.04; }); this.flags.forEach((f, i) => { f.rotation.x = Math.sin(t * 3 + i) * 0.35; });
    this.hype = Math.max(0, this.hype - dt * 0.35); const m = new THREE.Matrix4(), q = new THREE.Quaternion(), v = new THREE.Vector3(), s = new THREE.Vector3(), Y = new THREE.Vector3(0, 1, 0); for (const [x, z, p, h, k, i, r] of this.fans) { const y = Math.max(0, Math.sin(t * (2 + this.hype * 7) + p)) * (0.01 + this.hype * 0.2); this.fanM[k].setMatrixAt(i, m.compose(v.set(x, y, z), q.setFromAxisAngle(Y, r + Math.sin(t * 0.7 + p) * 0.12), s.setScalar(h))); } this.fanM.forEach(o => (o.instanceMatrix.needsUpdate = true));
  }
}
