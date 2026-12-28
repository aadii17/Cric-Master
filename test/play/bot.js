// Plays the real game through real key events. Loaded into the page by the play-through tests.
(() => {
  const log = (window.botLog = { fours: 0, sixes: 0, wkts: 0, hits: 0, runs: 0, rel: [], ends: 0 }), dn = new Set();
  const key = (c, down) => { if (down === dn.has(c)) return; down ? dn.add(c) : dn.delete(c); window.dispatchEvent(new KeyboardEvent(down ? 'keydown' : 'keyup', { code: c, key: c, bubbles: true })); };
  const K = [{ a: 'KeyS', b: 'KeyD', x: 'KeyA', y: 'KeyW', run: 'Space', l: 'ArrowLeft', r: 'ArrowRight', u: 'ArrowUp', d: 'ArrowDown' }, { a: 'KeyJ', b: 'KeyK', x: 'KeyI', y: 'KeyU', run: 'KeyL', l: 'ArrowLeft', r: 'ArrowRight', u: 'ArrowUp', d: 'ArrowDown' }], P1 = { a: 'KeyF', b: 'KeyG', x: 'KeyT', y: 'KeyY', run: 'KeyH', l: 'KeyA', r: 'KeyD', u: 'KeyW', d: 'KeyS' };
  let n = 0, plan = null, last = '', ran = false; const all = o => Object.values(o).forEach(c => key(c, false));
  window.makeBot = (o = {}) => sim => {
    const duo = sim.humans[0] && sim.humans[1], km = i => (duo ? (i ? K[1] : P1) : K[0]); if (sim.state !== last) { if (sim.state === 'ready') { n++; plan = null; ran = false; all(K[0]); all(K[1]); all(P1); } if (sim.state === 'play' && sim.hit) log.hits++; last = sim.state; }
    if (sim.humans[sim.bat]) { const k = km(sim.bat); if (sim.state === 'ball' && !sim.shot) { plan ??= { shot: o.shot || 'abxa'[n % 4], dir: o.dir ?? ['', 'r', 'l', ''][n % 4] }; if (plan.dir) key(k[plan.dir], true); if ((sim.tc - sim.bt) / 0.6 - 0.2 < 0.02 + (o.err || 0)) key(k[plan.shot], true); } else if (sim.shot) { all(k); } if (sim.state === 'play' && sim.hit && !sim.counted && !ran && sim.plan && sim.hit.t > 0.15 && sim.hit.t + 2.6 < sim.plan.back) { ran = true; key(k.run, true); log.runs++; } else key(k.run, false); }
    if (sim.humans[sim.bowl]) { const k = km(sim.bowl); if (sim.state === 'ready' && sim.st > 0.7) { const tx = o.markX ?? 5.4; key(k.u, false); key(k.d, false); if (Math.abs(sim.mark.x - tx) > 0.25 && !duo) key(sim.mark.x < tx ? (sim.view < 0 ? k.u : k.d) : sim.view < 0 ? k.d : k.u, true); else key(k[o.ball || 'abxy'[n % 4]], true); } if (sim.state === 'runup') { if (o.curl) key(k.r, true); if (sim.meter > 0.86) { if (sim.rel == null) log.rel.push(+sim.meter.toFixed(2)); all(k); } } }
  };
})();
