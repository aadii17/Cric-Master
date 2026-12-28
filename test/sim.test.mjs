import { Sim, LEVELS, R, blankInput } from '../src/sim.js'; import assert from 'node:assert';
const dt = 1 / 60, only = process.argv[2];
for (const overs of only ? (only === 'lessons' ? [] : [+only]) : [2, 5, 10]) for (const level of [0, 1, 2]) {
  const N = overs === 10 ? 12 : 30; let runs = 0, wk = 0, balls = 0, inn = 0, four = 0, six = 0, wd = 0, dots = 0, how = {}, chase = 0, tie = 0, secs = 0;
  for (let n = 0; n < N; n++) {
    const s = new Sim({ overs, level, humans: [false, false], seed: n * 91 + overs * 7 + level }); let f = 0, idle = 0, last = '';
    while (s.state !== 'over' && f++ < 60 * 60 * 60) {
      s.step(dt); if (s.state === 'break') { inn++; tally(s.inn); s.second(); } const key = s.state + s.inn.balls + s.inn.runs + s.inn.wkts; idle = key === last ? idle + dt : 0; last = key; assert(idle < 25, `stuck in ${s.state}`);
      for (const e of s.events) { if (e.type === 'four') four++; if (e.type === 'six') six++; if (e.type === 'wide') wd++; if (e.type === 'wicket') how[e.how] = (how[e.how] || 0) + 1; if (e.type === 'scored' && !e.runs) dots++; } s.events.length = 0;
      assert(Number.isFinite(s.ball.x + s.ball.y + s.ball.z), 'ball NaN'); for (const p of s.fielders) assert(Number.isFinite(p.x + p.z + p.face) && Math.hypot(p.x, p.z) < R + 6, 'fielder lost');
    }
    assert(s.state === 'over', 'match did not end'); inn++; tally(s.inn); const w = s.winner(); tie += w < 0; chase += w === s.inn.team; secs += f / 60;
    for (const i of s.inns) { assert(i.balls <= overs * 6 && i.wkts <= 10); assert.equal(i.runs, i.extras + i.cards.reduce((a, c) => a + c.r, 0), 'runs do not add up'); assert.equal(i.runs, i.bowlers.reduce((a, c) => a + c.runs, 0), 'bowling figures do not add up'); assert.equal(i.balls, i.bowlers.reduce((a, c) => a + c.balls, 0)); }
  }
  function tally(i) { runs += i.runs; wk += i.wkts; balls += i.balls; }
  console.log(`${overs} ov L${level}: ${(runs / inn).toFixed(0)} runs/inns  RR ${(runs / balls * 6).toFixed(1)}  wkts ${(wk / inn).toFixed(1)}  4s ${(four / inn).toFixed(1)} 6s ${(six / inn).toFixed(1)} wd ${(wd / inn).toFixed(1)} dots ${(dots / balls * 100).toFixed(0)}%  chase won ${chase}/${N} tie ${tie}  ${JSON.stringify(how)}  ${(secs / N / 60).toFixed(1)} min`);
}
// Every lesson can be finished by doing what it says, without luck: a steady player gets there within a dozen balls.
if (!only || only === 'lessons') {
  const { LESSONS } = await import('../src/lessons.js'); const HOW = [{ k: 'a' }, { k: 'x', mx: 1 }, { k: 'y' }, { k: 'b' }, { k: 'a', run: 1 }, { bowl: 1, to: [6.4, -0.1] }, { bowl: 1 }, { bowl: 1, curl: 1 }, { bowl: 1 }]; assert.equal(HOW.length, LESSONS.length);
  LESSONS.forEach((l, i) => { let worst = 0; for (let seed = 0; seed < 25; seed++) { const s = l.setup(), h = HOW[i]; s.seed = seed * 131 + i; let balls = 0, ok = false;
    for (let f = 0; f < 60 * 120 && !ok; f++) { const q = blankInput(); if (h.bowl) { if (s.state === 'ready') { if (h.to && Math.abs(s.mark.x - h.to[0]) > 0.2) q.mz = s.mark.x < h.to[0] ? -1 : 1; else q.a = s.st > 0.6; } else if (s.state === 'runup') { q.a = s.meter < 0.86; q.mx = h.curl || 0; } } else { q.mx = h.mx || 0; q[h.k] = s.state === 'ball' && (s.tc - s.bt) / 0.6 - 0.2 < 0.03; q.run = !!h.run && s.state === 'play' && f % 2 === 0 && !s.run.on && s.run.n === 0; }
      s.step(dt, [q]); const ev = s.events.splice(0); balls += ev.filter(e => e.type === 'release').length; ok = l.done(s, ev); } assert(ok, `lesson ${i + 1} (${l.title}) could not be finished`); worst = Math.max(worst, balls); } assert(worst <= 12, `lesson ${i + 1} took ${worst} balls`); console.log(`lesson ${i + 1} ${l.title}: worst case ${worst} ball(s)`); });
}
