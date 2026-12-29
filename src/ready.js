// Getting ready without making anyone wait. First only what the start screen shows; the cricket ground follows in small steps behind the menu.
const KINDS = ['map', 'emissiveMap', 'alphaMap'];
const pictures = roots => { const s = new Set(); for (const q of roots) q.traverse(o => { for (const m of [o.material || []].flat()) for (const k of KINDS) if (m[k] && !m[k].isRenderTargetTexture) s.add(m[k]); }); return s; };
const within = (jobs, ms) => Promise.race([Promise.all(jobs), new Promise(d => setTimeout(d, ms))]);

export class Ready {
  constructor(r, paint, scene, cam, world) { Object.assign(this, { r, paint, scene, cam, world, done: false, hurry: false }); }
  // one step per picture, or straight on when a match is already waiting
  step() { return this.hurry ? new Promise(r => setTimeout(r, 0)) : new Promise(r => { const t = setTimeout(r, 250); requestAnimationFrame(() => { clearTimeout(t); r(); }); }); }
  // Drawing programs are built side by side by the graphics driver, and pictures travel over while it works.
  async menu() {
    const { r, paint: p, scene, cam, world: w } = this, jobs = [], q = p.scene.children[0], add = (s, c, target, whole) => { r.setRenderTarget(target); jobs.push(r.compileAsync(s, c, whole)); };
    const roots = scene.children.filter(o => o.visible && !o.isLight && o !== w.scene); add(w.skyScene, w.skyCam, w.pano); for (const o of roots) add(o, cam, p.rt, scene); q.material = p.m; add(p.scene, p.cam, p.lo); q.material = p.up; add(p.scene, p.cam, null); r.setRenderTarget(null);
    for (const t of pictures(roots)) r.initTexture(t); await within(jobs, 8000);
  }
  // extras: makes a few players so their look is ready too; returns how to clear them away.
  async match(extras) {
    const { r, paint: p, scene, cam, world: w } = this; await this.step(); const clear = extras.map(make => make()); r.setRenderTarget(p.rt); const job = r.compileAsync(scene, cam); r.setRenderTarget(null);
    for (;;) { const t = performance.now(); let more = true; while (more && performance.now() - t < (this.hurry ? 60 : 8)) more = !w.turfing.next().done; if (!more) break; await this.step(); } w.turf.needsUpdate = true;
    const rest = scene.children.filter(o => !o.isLight && (o === w.scene || !o.visible));
    for (const t of pictures(rest)) { await this.step(); r.initTexture(t); } await within([job], 8000);
    // draw everything once where nobody sees it, a handful of things per frame
    const parts = rest.flatMap(o => (o === w.scene ? o.children : [o])); for (let i = 0; i < parts.length; i += 2) { await this.step(); this.unseen(parts.slice(i, i + 2)); }
    clear.forEach(f => f()); this.done = true;
  }
  unseen(few) {
    const { r, paint: p, scene, cam, world: w } = this, was = [], cull = [], put = (o, v) => { was.push([o, o.visible]); o.visible = v; }; for (const o of scene.children) if (!o.isLight) put(o, false); for (const o of w.scene.children) put(o, false);
    for (const o of few) { put(o, true); if (o.parent !== scene) put(o.parent, true); o.traverse(q => { if (q !== o) put(q, true); if (q.frustumCulled) { cull.push(q); q.frustumCulled = false; } }); }
    r.shadowMap.needsUpdate = true; r.setRenderTarget(p.rt); r.render(scene, cam); r.setRenderTarget(null); r.shadowMap.needsUpdate = true; for (const o of cull) o.frustumCulled = true; for (const [o, v] of was.reverse()) o.visible = v;
  }
}
