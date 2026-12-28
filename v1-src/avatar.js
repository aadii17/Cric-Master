import * as THREE from 'three';
const grad = new THREE.DataTexture(new Uint8Array([120, 120, 120, 255, 205, 205, 205, 255, 255, 255, 255, 255]), 3, 1); grad.minFilter = grad.magFilter = THREE.NearestFilter; grad.needsUpdate = true;
export const toon = (color, o = {}) => new THREE.MeshToonMaterial({ color, gradientMap: grad, ...o });
const ink = new THREE.MeshBasicMaterial({ color: 0x1a1c33, side: THREE.BackSide });
ink.onBeforeCompile = s => { s.vertexShader = s.vertexShader.replace('#include <begin_vertex>', 'vec3 transformed = position + normalize(normal) * 0.022;'); };
const mesh = (geo, mat, parent, x = 0, y = 0, z = 0, line = true) => {
  const m = new THREE.Mesh(geo, mat); m.position.set(x, y, z); m.castShadow = true; parent.add(m); if (line) m.add(new THREE.Mesh(geo, ink)); return m;
};
const cap = (r, l) => new THREE.CapsuleGeometry(r, l, 4, 10);
const GEO = {
  torso: new THREE.CapsuleGeometry(0.2, 0.3, 5, 14).scale(0.82, 1, 1.08), shorts: new THREE.CylinderGeometry(0.2, 0.235, 0.24, 14).scale(0.9, 1, 1.05), head: new THREE.SphereGeometry(0.2, 18, 14).scale(0.95, 1.08, 0.95),
  upArm: cap(0.062, 0.2), sleeve: cap(0.085, 0.1), foreArm: cap(0.052, 0.19), thigh: cap(0.088, 0.24), legHem: new THREE.CylinderGeometry(0.105, 0.125, 0.2, 12), shin: cap(0.062, 0.22), sock: cap(0.07, 0.1),
  shoe: cap(0.07, 0.14).rotateZ(Math.PI / 2), eye: new THREE.SphereGeometry(0.026, 8, 8), ear: new THREE.SphereGeometry(0.045, 8, 8),
  cap: new THREE.SphereGeometry(0.222, 18, 12, 0, Math.PI * 2, 0, Math.PI * 0.52), blob: new THREE.IcosahedronGeometry(0.105, 1), tail: cap(0.065, 0.24), band: new THREE.TorusGeometry(0.2, 0.024, 6, 20).rotateX(Math.PI / 2),
};
const SKIN = [0xf2c29b, 0xc98a5b, 0x8a5533, 0xe3a878, 0x6b4028], HAIR = [0x2b1d1a, 0x6b3a1e, 0xd8622b, 0xe8bd5a, 0x181a26];
const num = (n, col) => { const c = document.createElement('canvas'); c.width = c.height = 64; const g = c.getContext('2d'); g.fillStyle = col; g.font = '700 52px "Lilita One"'; g.textAlign = 'center'; g.textBaseline = 'middle'; g.fillText(n, 32, 35); const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; return t; };

export class Avatar {
  constructor(i, kit, n = i) {
    const skin = toon(SKIN[[0, 2, 1, 3, 4, 1, 0, 2, 3, 4][n % 10]]), hair = toon(HAIR[[1, 4, 0, 3, 0, 2, 3, 0, 1, 4][n % 10]]), shirt = toon(kit.shirt), shorts = toon(kit.shorts), sock = toon(kit.sock), shoe = toon(kit.shoe), eye = new THREE.MeshBasicMaterial({ color: 0x1a1c33 });
    this.root = new THREE.Group(); this.root.scale.setScalar(1.18); this.body = new THREE.Group(); this.body.position.y = 0.8; this.root.add(this.body); this.phase = i;
    this.up = new THREE.Group(); this.body.add(this.up);
    mesh(GEO.torso, shirt, this.up, 0, 0.3); mesh(GEO.shorts, shorts, this.body, 0, 0.02);
    const pl = new THREE.Mesh(new THREE.PlaneGeometry(0.26, 0.26), new THREE.MeshBasicMaterial({ map: num(kit.gk ? 1 : (i % 9) + 2, kit.num), transparent: true })); pl.position.set(-0.178, 0.34, 0); pl.rotation.y = -Math.PI / 2; this.up.add(pl);
    this.head = new THREE.Group(); this.head.position.y = 0.78; this.up.add(this.head); mesh(GEO.head, skin, this.head);
    for (const z of [-1, 1]) { mesh(GEO.eye, eye, this.head, 0.178, 0.01, z * 0.07, false); mesh(GEO.ear, skin, this.head, -0.01, -0.01, z * 0.19); }
    const style = i % 5, hc = mesh(GEO.cap, hair, this.head, -0.022, 0.022); hc.rotation.z = 0.28;
    if (style === 0) for (let k = 0; k < 8; k++) mesh(GEO.blob, hair, this.head, Math.cos(k * 0.8) * 0.13 - 0.03, 0.17 + (k % 2) * 0.04, Math.sin(k * 0.8) * 0.14);
    this.tail = new THREE.Group(); this.tail.position.set(-0.19, 0.08, 0); this.head.add(this.tail);
    if (style === 1) mesh(GEO.tail, hair, this.tail, -0.03, -0.14);
    if (style === 2) mesh(GEO.blob, hair, this.head, -0.06, 0.27).scale.setScalar(1.15);
    if (style === 3) for (let k = 0; k < 3; k++) mesh(GEO.blob, hair, this.head, 0.1, 0.17, (k - 1) * 0.09).scale.set(1, 0.8, 0.8);
    if (style === 4) mesh(GEO.band, toon(0xff5a3c), this.head, 0, 0.075, 0, false);
    this.arms = []; this.legs = [];
    for (const z of [-1, 1]) {
      const a = new THREE.Group(); a.position.set(0, 0.47, z * 0.235); this.up.add(a); mesh(GEO.sleeve, shirt, a, 0, -0.06); mesh(GEO.upArm, skin, a, 0, -0.14);
      const f = new THREE.Group(); f.position.y = -0.27; a.add(f); mesh(GEO.foreArm, kit.gk ? toon(0xffffff) : skin, f, 0, -0.1); this.arms.push([a, f, z]);
      const l = new THREE.Group(); l.position.set(0, -0.03, z * 0.105); this.body.add(l); mesh(GEO.legHem, shorts, l, 0, -0.12); mesh(GEO.thigh, skin, l, 0, -0.18);
      const s = new THREE.Group(); s.position.y = -0.37; l.add(s); mesh(GEO.shin, skin, s, 0, -0.14); mesh(GEO.sock, sock, s, 0, -0.22); mesh(GEO.shoe, shoe, s, 0.055, -0.345); this.legs.push([l, s, z]);
    }
  }
  pose([x, z, face, sp, act, t, dur, side, stun], dt, time) {
    const r = this.root, b = this.body, u = this.up, [aL, aR] = this.arms, [lL, lR] = this.legs, S = Math.sin, k = dur ? Math.min(1, t / dur) : 0;
    r.position.set(x, 0, z); r.rotation.set(0, -face, 0); b.rotation.set(0, 0, 0); b.position.set(0, 0.8, 0); u.rotation.set(0, 0, 0);
    this.phase += dt * (3 + sp * 2.05); const run = Math.min(1, sp / 5), w = S(this.phase), idle = S(time * 2.4 + r.id) * (1 - run);
    b.position.y += Math.abs(S(this.phase)) * 0.07 * run + idle * 0.008; u.rotation.z = -0.06 - 0.24 * run; u.rotation.y = w * 0.16 * run; this.tail.rotation.z = -0.25 - run * 0.8 + w * 0.15;
    const leg = ([h, s], a, bend) => { h.rotation.set(0, 0, a); s.rotation.z = -bend; }, arm = ([h, f, zz], a, bend, out = 0.12) => { h.rotation.set(-out * zz, 0, a); f.rotation.z = bend; };
    leg(lL, w * 0.95 * run + 0.06, 0.12 + Math.max(0, S(this.phase - 1.9)) * 1.5 * run); leg(lR, -w * 0.95 * run + 0.02, 0.12 + Math.max(0, -S(this.phase - 1.9)) * 1.5 * run);
    arm(aL, -w * 0.95 * run, 0.35 + run * 1.0, 0.18 + idle * 0.03); arm(aR, w * 0.95 * run, 0.35 + run * 1.0, 0.18 + idle * 0.03);
    if (act === 'kick' || act === 'volley') { const s = k < 0.3 ? -k / 0.3 : -1 + (k - 0.3) / 0.35 * 2.5; leg(lR, Math.min(1.5, s * (act === 'volley' ? 1.5 : 1.1)), k < 0.45 ? 1.0 : 0.1); leg(lL, 0.1, 0.25); arm(aL, 0.9, 0.3, 0.9); arm(aR, -0.9, 0.3, 0.7); u.rotation.z = 0.12; }
    if (act === 'slide' || (act === '' && stun > 0.2 && stun < 0.36 && sp > 2)) { b.position.y = 0.26; b.rotation.z = 1.05; leg(lR, 0.55, 0.05); leg(lL, 0.2, 1.3); arm(aL, -1.0, 0.2, 0.7); arm(aR, -0.7, 0.2, 0.8); }
    if (act === 'fall') { const d = S(Math.min(1, k * 1.25) * Math.PI); b.rotation.z = -1.45 * d; b.position.y = 0.8 - 0.58 * d; arm(aL, 2.4 * d, 0.3, 0.4); arm(aR, 2.2 * d, 0.3, 0.5); }
    if (act === 'dive') { const d = Math.min(1, k * 3.2), e = k > 0.75 ? 1 - (k - 0.75) * 4 : 1; b.rotation.x = side * Math.cos(face) * 1.35 * d * e * (Math.cos(face) < 0 ? 1 : 1); b.position.y = 0.8 - 0.35 * d * e + S(k * Math.PI) * 0.35; arm(aL, 2.9, 0.1, 0.1); arm(aR, 2.9, 0.1, 0.1); leg(lL, 0.25, 0.7); leg(lR, -0.1, 0.3); }
    if (act === 'bicycle') { // jump, tip back, scissor, land and roll up
      const j = Math.min(1, k / 0.72), h = S(j * Math.PI), tilt = k < 0.62 ? S(Math.min(1, k / 0.32) * Math.PI / 2) * 1.95 : 1.95 * (1 - (k - 0.62) / 0.38);
      r.rotation.y = -face + Math.PI; b.rotation.z = Math.max(0, tilt); b.position.y = Math.max(0.3 + 0.5 * Math.min(1, Math.abs(k - 0.72) * 3.5), 0.8 + h * 0.75 - (k > 0.6 ? 0.2 : 0)); const c = (k - 0.12) / 0.26;
      leg(lR, c < 0 ? -0.5 : Math.min(1.75, -0.5 + c * 2.4), 0.12); leg(lL, c < 0.4 ? 1.35 : Math.max(0.1, 1.35 - (c - 0.4) * 2), 0.65); arm(aL, -0.7, 0.3, 1.2); arm(aR, -0.7, 0.3, 1.2);
    }
    if (act === 'cheer') { const h = Math.abs(S(t * 7)); b.position.y += h * 0.3; arm(aL, 2.75 + h * 0.2, 0.15, 0.4); arm(aR, 2.75 - h * 0.2, 0.15, 0.4); leg(lL, 0.3 * h, 0.7 * h); leg(lR, -0.1, 0.6 * h); }
  }
}
export const KITS = [
  { shirt: 0x2f66f0, shorts: 0xfff4dc, sock: 0x2f66f0, shoe: 0xff5a3c, num: '#fff4dc' }, { shirt: 0xffc22e, shorts: 0x23304f, sock: 0xffc22e, shoe: 0xffffff, num: '#23304f' },
  { shirt: 0x24b58c, shorts: 0x1b3b44, sock: 0x24b58c, shoe: 0xffffff, num: '#ffffff', gk: true }, { shirt: 0xf0557c, shorts: 0x3a2347, sock: 0xf0557c, shoe: 0xffffff, num: '#ffffff', gk: true },
];
