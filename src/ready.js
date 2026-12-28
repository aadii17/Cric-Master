// Getting ready without making anyone wait. First only what the start screen shows; the cricket ground follows in small steps behind the menu.
const frame = () => new Promise(r => requestAnimationFrame(r)), KINDS = ['map', 'emissiveMap', 'alphaMap'];
const pictures = roots => { const s = new Set(); for (const q of roots) q.traverse(o => { for (const m of [o.material || []].flat()) for (const k of KINDS) if (m[k] && !m[k].isRenderTargetTexture) s.add(m[k]); }); return s; };
const within = (jobs, ms) => Promise.race([Promise.all(jobs), new Promise(d => setTimeout(d, ms))]);

export class Ready {
  constructor(r, paint, scene, cam, world) { Object.assign(this, { r, paint, scene, cam, world, done: false, stop: false }); }
  // Drawing programs are built side by side by the graphics driver, and pictures travel over while it works.
  async menu() {
    const { r, paint: p, scene, cam, world: w } = this, jobs = [], q = p.scene.children[0], add = (s, c, target, whole) => { r.setRenderTarget(target); jobs.push(r.compileAsync(s, c, whole)); };
    const roots = scene.children.filter(o => o.visible && !o.isLight && o !== w.scene); add(w.skyScene, w.skyCam, w.pano); for (const o of roots) add(o, cam, p.rt, scene); q.material = p.m; add(p.scene, p.cam, p.lo); q.material = p.up; add(p.scene, p.cam, null); r.setRenderTarget(null);
    for (const t of pictures(roots)) r.initTexture(t); await within(jobs, 8000);
  }
  // extras: makes a few players so their look is ready too; returns how to clear them away.
  async match(extras) {
    const { r, paint: p, scene, cam, world: w } = this; await new Promise(d => setTimeout(d, 900)); for (;;) { if (this.stop) return; const t = performance.now(); let more = true; while (more && performance.now() - t < 5) more = !w.turfing.next().done; if (!more) break; await frame(); } w.turf.needsUpdate = true;
    const clear = []; for (const make of extras) { await frame(); if (this.stop) break; clear.push(make()); }
    const tidy = () => clear.forEach(f => f()); const rest = scene.children.filter(o => !o.isLight && (o === w.scene || !o.visible)); if (this.stop) return tidy();
    r.setRenderTarget(p.rt); const job = r.compileAsync(scene, cam); r.setRenderTarget(null); for (const t of pictures(rest)) { await frame(); if (this.stop) return tidy(); r.initTexture(t); } await within([job], 8000);
    // draw everything once where nobody sees it, a handful of things per frame
    const parts = rest.flatMap(o => (o === w.scene ? o.children : [o])); for (let i = 0; i < parts.length; i += 2) { await frame(); if (this.stop) return tidy(); this.unseen(parts.slice(i, i + 2)); }
    tidy(); this.done = true;
  }
  unseen(few) {
    const { r, paint: p, scene, cam, world: w } = this, was = [], cull = [], put = (o, v) => { was.push([o, o.visible]); o.visible = v; }; for (const o of scene.children) if (!o.isLight) put(o, false); for (const o of w.scene.children) put(o, false);
    for (const o of few) { put(o, true); if (o.parent !== scene) put(o.parent, true); o.traverse(q => { if (q !== o) put(q, true); if (q.frustumCulled) { cull.push(q); q.frustumCulled = false; } }); }
    r.shadowMap.needsUpdate = true; r.setRenderTarget(p.rt); r.render(scene, cam); r.setRenderTarget(null); r.shadowMap.needsUpdate = true; for (const o of cull) o.frustumCulled = true; for (const [o, v] of was.reverse()) o.visible = v;
  }
  // A match is starting: finish the lawn now, the rest is made as it comes into view.
  now() { if (this.stop) return; this.stop = true; while (!this.world.turfing.next().done); if (!this.done) this.world.turf.needsUpdate = true; }
}
